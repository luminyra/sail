package main

import (
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"strings"
	"time"

	"github.com/luminyra/moor"
)

type frameVec struct {
	Name    string `json:"name"`
	Kind    int    `json:"kind"`
	Flags   int    `json:"flags"`
	Command uint32 `json:"command"`
	ID      uint32 `json:"id"`
	Payload string `json:"payload"`
	Bytes   string `json:"bytes"`
}

type closeVec struct {
	Reason    int    `json:"reason"`
	Text      string `json:"text"`
	Payload   string `json:"payload"`
	Reconnect bool   `json:"reconnect"`
	Name      string `json:"name"`
	Parsed    string `json:"parsedText"`
}

func main() {
	frames := []moor.Frame{
		{Kind: moor.KindAuth, ID: 1, Payload: []byte("eyJhbGciOi.token.sig")},
		{Kind: moor.KindAuthOK, ID: 1, Payload: moor.AppendWelcome(nil, moor.Welcome{IdleTimeout: 90000, Time: 1765700000000, Session: "sess-1"})},
		{Kind: moor.KindPing, ID: 7},
		{Kind: moor.KindPong, ID: 7},
		{Kind: moor.KindRequest, Command: 0x00010001, ID: 0x0a0b0c0d, Payload: []byte{0x08, 0x96, 0x01}},
		{Kind: moor.KindResponse, Flags: moor.FlagError, Command: 0x00010001, ID: 0x0a0b0c0d, Payload: []byte(`{"code":"NOT_FOUND","message":"No such chat."}`)},
		{Kind: moor.KindPush, Command: 0x00018001, Payload: []byte{1, 2, 3}},
		moor.CloseFrame(moor.ReasonReconnect, "10.0.0.1:7000"),
		{Kind: moor.KindRefresh, ID: 0xffffffff, Payload: []byte("new")},
		{Kind: moor.Kind(42), Command: 0xffffffff},
	}
	var fv []frameVec
	for i, f := range frames {
		fv = append(fv, frameVec{Name: f.Kind.String() + "-" + string(rune('a'+i)), Kind: int(f.Kind), Flags: int(f.Flags), Command: f.Command, ID: f.ID, Payload: hex.EncodeToString(f.Payload), Bytes: hex.EncodeToString(moor.AppendFrame(nil, f))})
	}
	var cv []closeVec
	for _, c := range []struct {
		r moor.Reason
		t string
	}{{0, ""}, {1, "unauthorized"}, {2, ""}, {3, "replaced"}, {6, "drain"}, {7, ""}, {8, ""}, {9, "bad"}, {99, ""}, {100, "app"}, {499, ""}, {500, "session ended: logout"}, {999, ""}, {4, strings.Repeat("é", 100)}} {
		f := moor.CloseFrame(c.r, c.t)
		r, text := moor.ParseClose(f.Payload)
		cv = append(cv, closeVec{Reason: int(r), Text: c.t, Payload: hex.EncodeToString(f.Payload), Reconnect: r.Reconnect(), Name: r.String(), Parsed: text})
	}
	w := moor.Welcome{IdleTimeout: 90000, Time: 1765700000123, Session: "会话-abc"}
	exp := time.UnixMilli(1765700900000)
	out := map[string]any{
		"source":  "generated from github.com/luminyra/moor's codec",
		"frames":  fv,
		"closes":  cv,
		"welcome": map[string]any{"idleMs": 90000, "timeMs": 1765700000123, "session": w.Session, "payload": hex.EncodeToString(moor.AppendWelcome(nil, w))},
		"expiry":  map[string]any{"ms": 1765700900000, "payload": hex.EncodeToString(moor.AppendExpiry(nil, exp)), "zero": hex.EncodeToString(moor.AppendExpiry(nil, time.Time{}))},
	}
	e := json.NewEncoder(os.Stdout)
	e.SetIndent("", "  ")
	if err := e.Encode(out); err != nil {
		fmt.Fprintln(os.Stderr, "vectors:", err)
		os.Exit(1)
	}
}
