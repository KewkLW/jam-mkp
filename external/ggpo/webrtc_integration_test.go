package ggpo_test

import (
	"bytes"
	"sync"
	"testing"
	"time"

	"github.com/ikemen-engine/ggpo"
	"github.com/ikemen-engine/ggpo/internal/messages"
	"github.com/ikemen-engine/ggpo/internal/mocks"
	"github.com/ikemen-engine/ggpo/internal/protocol"
)

type loopbackSignalServer struct{}

type loopbackWebRTCConn struct {
	base       mocks.FakeP2PConnection
	mu         sync.Mutex
	receiveSeq []uint16
	peer       *loopbackWebRTCConn
}

func (s *loopbackSignalServer) pair(aHandler, bHandler ggpo.MessageHandlerCompat, aPort, bPort int, ip string) (*loopbackWebRTCConn, *loopbackWebRTCConn) {
	aBase := mocks.NewFakeP2PConnection(aHandler.Handler(), aPort, ip)
	bBase := mocks.NewFakeP2PConnection(bHandler.Handler(), bPort, ip)
	a := &loopbackWebRTCConn{base: aBase}
	b := &loopbackWebRTCConn{base: bBase}
	a.peer = b
	b.peer = a
	return a, b
}

func (c *loopbackWebRTCConn) SendTo(msg messages.UDPMessage, remoteIP string, remotePort int) {
	if c.peer != nil {
		c.peer.mu.Lock()
		c.peer.receiveSeq = append(c.peer.receiveSeq, msg.Header().SequenceNumber)
		c.peer.mu.Unlock()
	}
	c.base.SendTo(msg, remoteIP, remotePort)
}

func (c *loopbackWebRTCConn) Read(messageChan chan transport.MessageChannelItem) {}

func (c *loopbackWebRTCConn) Close() {}

type handlerCompat interface {
	HandleMessage(ipAddress string, port int, msg messages.UDPMessage, len int)
}

type peerHandler struct{ h handlerCompat }

func (p peerHandler) Handler() handlerCompat { return p.h }

func TestWebRTCLoopbackTransportIntegration(t *testing.T) {
	server := &loopbackSignalServer{}
	session1 := mocks.NewFakeSession()
	session2 := mocks.NewFakeSession()
	localPort := 7000
	remotePort := 7001
	remoteIP := "127.2.1.1"
	inputSize := 4

	p1 := ggpo.NewPeer(&session1, localPort, 2, inputSize)
	p2 := ggpo.NewPeer(&session2, remotePort, 2, inputSize)
	conn1, conn2 := server.pair(peerHandler{&p2}, peerHandler{&p1}, localPort, remotePort, remoteIP)

	if err := p1.InitializeConnection(conn1); err != nil {
		t.Fatal(err)
	}
	if err := p2.InitializeConnection(conn2); err != nil {
		t.Fatal(err)
	}

	player1 := ggpo.NewLocalPlayer(20, 1)
	player2 := ggpo.NewRemotePlayer(20, 2, remoteIP, remotePort)
	var p1Local ggpo.PlayerHandle
	var p1Remote ggpo.PlayerHandle
	if err := p1.AddPlayer(&player1, &p1Local); err != nil {
		t.Fatal(err)
	}
	if err := p1.AddPlayer(&player2, &p1Remote); err != nil {
		t.Fatal(err)
	}

	player1 = ggpo.NewRemotePlayer(20, 1, remoteIP, localPort)
	player2 = ggpo.NewLocalPlayer(20, 2)
	var p2Remote ggpo.PlayerHandle
	var p2Local ggpo.PlayerHandle
	if err := p2.AddPlayer(&player1, &p2Remote); err != nil {
		t.Fatal(err)
	}
	if err := p2.AddPlayer(&player2, &p2Local); err != nil {
		t.Fatal(err)
	}

	advance := func() int64 {
		return time.Now().Add(2 * time.Second).UnixMilli()
	}
	for i := 0; i < protocol.NumSyncPackets; i++ {
		if err := p1.Idle(0, advance); err != nil {
			t.Fatal(err)
		}
		if err := p2.Idle(0, advance); err != nil {
			t.Fatal(err)
		}
	}

	input1 := []byte{1, 2, 3, 4}
	input2 := []byte{4, 3, 2, 1}
	for i := 0; i < 4; i++ {
		if err := p1.Idle(0); err != nil {
			t.Fatal(err)
		}
		if err := p2.Idle(0); err != nil {
			t.Fatal(err)
		}
		if err := p1.AddLocalInput(p1Local, input1, len(input1)); err != nil {
			t.Fatal(err)
		}
		if err := p2.AddLocalInput(p2Local, input2, len(input2)); err != nil {
			t.Fatal(err)
		}
		if err := p1.AdvanceFrame(ggpo.DefaultChecksum); err != nil {
			t.Fatal(err)
		}
		if err := p2.AdvanceFrame(ggpo.DefaultChecksum); err != nil {
			t.Fatal(err)
		}
	}

	var disconnectFlags int
	vals1, err := p1.SyncInput(&disconnectFlags)
	if err != nil {
		t.Fatal(err)
	}
	vals2, err := p2.SyncInput(&disconnectFlags)
	if err != nil {
		t.Fatal(err)
	}
	if len(vals1) != 2 || len(vals2) != 2 {
		t.Fatalf("expected 2-player synchronized inputs, got %d and %d", len(vals1), len(vals2))
	}
	if !bytes.Equal(vals1[0], vals2[0]) || !bytes.Equal(vals1[1], vals2[1]) {
		t.Fatalf("synchronized inputs differ: p1=%v p2=%v", vals1, vals2)
	}

	assertOrdered := func(name string, seq []uint16) {
		for i := 1; i < len(seq); i++ {
			if seq[i] < seq[i-1] {
				t.Fatalf("%s received out-of-order sequence numbers: %v", name, seq)
			}
		}
	}
	conn1.mu.Lock()
	seq1 := append([]uint16(nil), conn1.receiveSeq...)
	conn1.mu.Unlock()
	conn2.mu.Lock()
	seq2 := append([]uint16(nil), conn2.receiveSeq...)
	conn2.mu.Unlock()
	if len(seq1) == 0 || len(seq2) == 0 {
		t.Fatalf("expected both peers to receive packets, got %d and %d", len(seq1), len(seq2))
	}
	assertOrdered("p1", seq1)
	assertOrdered("p2", seq2)
}
