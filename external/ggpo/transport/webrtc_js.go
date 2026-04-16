//go:build js && wasm

package transport

import (
	"errors"
	"syscall/js"
	"time"

	"github.com/ikemen-engine/ggpo/internal/messages"
)

type WebRTCBridgeConfig struct {
	LocalPeerID  string
	RemotePeerID string
	SignalingURL string
	ChannelLabel string
}

type WebRTC struct {
	bridge js.Value
}

func NewWebRTCFromJS(cfg WebRTCBridgeConfig) (WebRTC, error) {
	bridge := js.Global().Get("ikemenNetcode")
	if !bridge.Truthy() {
		return WebRTC{}, errors.New("ikemenNetcode bridge is not available")
	}
	if open := bridge.Get("open"); open.Truthy() && open.Type() == js.TypeFunction {
		result := open.Invoke(js.ValueOf(map[string]any{
			"localPeerId":  cfg.LocalPeerID,
			"remotePeerId": cfg.RemotePeerID,
			"signalingUrl": cfg.SignalingURL,
			"channelLabel": cfg.ChannelLabel,
		}))
		if errText := jsErrorString(result); errText != "" {
			return WebRTC{}, errors.New(errText)
		}
	}
	return WebRTC{bridge: bridge}, nil
}

func (w WebRTC) SendTo(msg messages.UDPMessage, remoteIp string, remotePort int) {
	if !w.bridge.Truthy() {
		return
	}
	send := w.bridge.Get("send")
	if !send.Truthy() || send.Type() != js.TypeFunction || msg == nil {
		return
	}
	buf := msg.ToBytes()
	packet := js.Global().Get("Uint8Array").New(len(buf))
	js.CopyBytesToJS(packet, buf)
	send.Invoke(packet, remoteIp, remotePort)
}

func (w WebRTC) Read(messageChan chan MessageChannelItem) {
	if !w.bridge.Truthy() {
		return
	}
	poll := w.bridge.Get("poll")
	if !poll.Truthy() || poll.Type() != js.TypeFunction {
		return
	}
	for {
		queue := poll.Invoke()
		if !queue.Truthy() {
			time.Sleep(5 * time.Millisecond)
			continue
		}
		length := queue.Length()
		for i := 0; i < length; i++ {
			item := queue.Index(i)
			data := item.Get("data")
			if !data.Truthy() {
				continue
			}
			raw := make([]byte, data.Length())
			js.CopyBytesToGo(raw, data)
			msg, err := messages.DecodeMessageBinary(raw)
			if err != nil {
				continue
			}
			messageChan <- MessageChannelItem{
				Peer: peerAddress{
					Ip:   item.Get("peerIP").String(),
					Port: item.Get("peerPort").Int(),
				},
				Message: msg,
				Length:  len(raw),
			}
		}
		time.Sleep(5 * time.Millisecond)
	}
}

func (w WebRTC) Close() {
	if !w.bridge.Truthy() {
		return
	}
	closeFn := w.bridge.Get("close")
	if closeFn.Truthy() && closeFn.Type() == js.TypeFunction {
		closeFn.Invoke()
	}
}

func jsErrorString(v js.Value) string {
	if !v.Truthy() {
		return ""
	}
	if v.Type() == js.TypeString {
		return v.String()
	}
	if errField := v.Get("error"); errField.Truthy() {
		return errField.String()
	}
	return ""
}
