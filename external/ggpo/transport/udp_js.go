//go:build js && wasm

package transport

import "github.com/ikemen-engine/ggpo/internal/messages"

type Udp struct {
	messageHandler MessageHandler
	localPort      int
}

type UdpStats struct {
	BytesSent   int
	PacketsSent int
	KbpsSent    float64
}

func NewUdp(messageHandler MessageHandler, localPort int) Udp {
	return Udp{messageHandler: messageHandler, localPort: localPort}
}

func (u Udp) SendTo(msg messages.UDPMessage, remoteIp string, remotePort int) {}

func (u Udp) Read(messageChan chan MessageChannelItem) {}

func (u Udp) Close() {}

func (u Udp) IsInitialized() bool {
	return false
}
