# Micro402 – Solana HTTP 402 Streaming Payment System

Micro402 provides an advanced pay-per-second content monetization system using Solana.  
It enables developers to protect any video, audio, or data stream while charging users based on real-time consumption.

Micro402 implements a complete HTTP 402 Payment Required flow, wallet-based authorization, and automatic streaming session management.

---

## ⚡ Quick Start

### 1. Install Dependencies

```bash
npm install @solana/web3.js @solana/wallet-adapter-react
npm install @micro402/sdk
```
## Overview

Micro402 enables real-time, per-second billing for any streamable content.  
The protocol relies on:

- HTTP 402 Payment Required responses  
- On-chain signature verification  
- Wallet-based authorization  
- Automatic session metering  
- Developer-side integration for access control

This allows developers to charge users based on actual usage rather than static subscriptions.

## How It Works

1. The client requests a protected resource (video, audio, API, etc.)  
2. The server responds with an HTTP 402 payment request  
3. The user’s wallet sends a micro-transaction to the content provider  
4. The server verifies the signature on-chain  
5. Access is granted for a limited duration (per second)  
6. The cycle repeats as long as the user continues consuming the stream

This creates a seamless pay-as-you-go model powered by Solana.

## Server-Side Verification Example

```js
app.post("/verify", async (req, res) => {
  const { session_id, tx_signature, amount } = req.body;

  const verified = await micro402.verifyPayment({
    sessionId: session_id,
    signature: tx_signature,
    expectedAmount: amount,
  });

  return res.json({
    verified,
    access_granted: verified,
  });
});
```
