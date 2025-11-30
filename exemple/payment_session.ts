import { Session } from '../sdk/Session';

export function createTestSession() {
  const s = new Session(
    {
      contentType: 'video',
      pricePerSecond: 0.0001,
      wallet: 'PublicKey',
    },
    { network: 'mainnet-beta' }
  );

  return s;
}
