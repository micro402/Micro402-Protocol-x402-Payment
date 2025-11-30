# API Reference

This document describes all available API endpoints used by Micro402 for session creation, payment verification, and session data retrieval.

All endpoints follow standard JSON request/response formats and can be used with any backend framework.

---

# 1. POST /api/sessions/create

Creates a new streaming session and initializes the billing process.

## Request Body

```json
{
  "content_id": "string",
  "content_type": "video",
  "price_per_second": 0.0001,
  "wallet_address": "string"
}
