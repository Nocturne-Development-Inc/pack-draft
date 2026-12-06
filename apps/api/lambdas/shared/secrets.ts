import {
  GetSecretValueCommand,
  SecretsManagerClient,
  type SecretsManagerClientConfig,
} from "@aws-sdk/client-secrets-manager";

type CacheEntry = {
  promise: Promise<string>;
  expiresAt: number;
};

export type SecretReaderOptions = {
  client?: SecretsManagerClient;
  clientConfig?: SecretsManagerClientConfig;
  ttlMs?: number;
  now?: () => number;
};

export type SecretReader = {
  getString(secretId: string): Promise<string>;
  getJson<T>(secretId: string): Promise<T>;
};

export function createSecretReader(options: SecretReaderOptions = {}): SecretReader {
  const ttlMs = options.ttlMs ?? 5 * 60 * 1000;
  const now = options.now ?? Date.now;
  const cache = new Map<string, CacheEntry>();
  let client = options.client;

  function getClient(): SecretsManagerClient {
    if (!client) {
      client = new SecretsManagerClient(options.clientConfig ?? {});
    }
    return client;
  }

  async function fetchString(secretId: string): Promise<string> {
    const result = await getClient().send(new GetSecretValueCommand({ SecretId: secretId }));
    if (result.SecretString == null) {
      throw new Error(`Secret ${secretId} has no SecretString`);
    }
    return result.SecretString;
  }

  function getString(secretId: string): Promise<string> {
    const cached = cache.get(secretId);
    if (cached && cached.expiresAt > now()) {
      return cached.promise;
    }

    const promise = fetchString(secretId).catch((err: unknown) => {
      cache.delete(secretId);
      throw err;
    });
    cache.set(secretId, { promise, expiresAt: now() + ttlMs });
    return promise;
  }

  async function getJson<T>(secretId: string): Promise<T> {
    return JSON.parse(await getString(secretId)) as T;
  }

  return { getString, getJson };
}

export const secrets = createSecretReader();
