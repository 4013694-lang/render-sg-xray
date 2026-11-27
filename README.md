# render-sg-xray

VLESS + WebSocket node for Render free Web Service (Singapore region).

Render terminates TLS at the edge, so xray serves plain VLESS over
WebSocket and listens on `$PORT` (set by Render).

## Required environment variables (set in the Render dashboard, never commit)

- `UUID` — VLESS client id
- `WS_PATH` — WebSocket path, e.g. `/xxxx` (default `/vless`)

## Deploy

Render dashboard → New → Web Service → connect this repo →
Runtime: Docker → Region: Singapore → Plan: Free.
Set the two env vars above, deploy, and the service URL is the node address.

## Client

VLESS over WS+TLS: address = the Render service host, port 443,
TLS on, WS path = `$WS_PATH`, UUID = `$UUID`.
