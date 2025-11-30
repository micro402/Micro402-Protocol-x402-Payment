# Architecture Overview

Micro402 is built around four core components that work together to enable pay-per-second streaming payments using Solana.

The system manages wallet authorization, session billing, payment verification, and content unlocking.

---

# 1. Wallet Authorization Layer

This layer is responsible for:

- Connecting the user's Solana wallet
- Validating the wallet public key
- Managing authentication tokens
- Securing session initiation

It ensures the user is properly authenticated before any streaming can begin.

---

# 2. Streaming Session Engine

The session engine manages all logic related to:

- Per-second billing calculations
- Time tracking
- Recurring payment execution
- Session lifetime and expiration
- Replay protection

A session defines **what content is being consumed**, **for how long**, and **how much the user has paid** so far.

---

# 3. HTTP 402 Gateway

This gateway intercepts all requests to protected content.

Its responsibilities include:

- Returning `402 Payment Required` when payment is missing
- Providing the required payment details (recipient, amount, session_id)
- Checking whether the user has paid enough to continue
- Unlocking the content once payment is verified

This is the layer that transforms any API route or media endpoint into a **pay-per-access** resource.

---

# 4. Payment Verification Service

This service validates all Solana transactions received from the client.

It ensures:

- The transaction is confirmed on-chain  
- The amount paid matches the required cost  
- The transaction has not been reused (anti-replay)  
- The transaction belongs to the correct session  
- The user is allowed to proceed  

Once verification succeeds, the gateway allows the content to be streamed.

---

# Summary Diagram (Conceptual)

