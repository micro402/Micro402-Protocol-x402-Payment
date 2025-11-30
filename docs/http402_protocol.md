# HTTP 402 Payment Protocol

Micro402 implements a full HTTP 402 Payment Required flow to control access to protected content.

The protocol ensures that a user must complete a Solana payment before receiving video/audio/data content.

---

## 🔹 Step 1 — Client Requests Protected Content

GET /api/stream/content/123
Authorization: Bearer <wallet_token>


If payment is required, the server returns a `402 Payment Required`.

---

## 🔹 Step 2 — Server Responds With 402

```json
{
  "payment_required": true,
  "amount": "0.0001",
  "currency": "SOL",
  "recipient": "RecipientPublicKey",
  "session_id": "sess_123"
}

## 🔹 Step 3 — Client Submits Solana Transaction

POST /api/payment/verify

Request body:

{
  "session_id": "sess_123",
  "transaction_signature": "5xyz...",
  "amount": 0.0001
}


The backend verifies the transaction on-chain.

## 🔹 Step 4 — Access Granted

If the payment is valid:

HTTP/1.1 200 OK
Content-Type: video/mp4


The server starts streaming the protected content.