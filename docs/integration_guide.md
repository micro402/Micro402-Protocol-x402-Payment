# Integration Guide

This guide explains how to integrate Micro402 into any application using Solana wallets, streaming sessions, and real-time payments.

---

# 1. Wallet Connection (Frontend)

Micro402 requires a Solana wallet to authenticate users and authorize payments.

Example using Solana Wallet Adapter:

```ts
import { useWallet } from '@solana/wallet-adapter-react';

export function ConnectWallet() {
  const { publicKey, connected, connect } = useWallet();

  return (
    <button onClick={connect}>
      {connected ? publicKey.toBase58() : 'Connect Wallet'}
    </button>
  );
}
