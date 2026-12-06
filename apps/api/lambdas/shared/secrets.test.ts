import { describe, expect, it, vi } from "vitest";
import { createSecretReader } from "./secrets.js";

type FakeClient = {
  send: ReturnType<typeof vi.fn>;
};

function fakeClient(secretString: string | null, failTimes = 0): FakeClient {
  let failuresLeft = failTimes;
  return {
    send: vi.fn(async () => {
      if (failuresLeft > 0) {
        failuresLeft -= 1;
        throw new Error("boom");
      }
      return { SecretString: secretString };
    }),
  };
}

describe("createSecretReader", () => {
  it("reuses one request inside the TTL", async () => {
    const clock = { now: 1_000 };
    const client = fakeClient('{"password":"a"}');
    const reader = createSecretReader({
      client: client as never,
      ttlMs: 5_000,
      now: () => clock.now,
    });

    await expect(reader.getString("arn:secret")).resolves.toBe('{"password":"a"}');
    await expect(reader.getString("arn:secret")).resolves.toBe('{"password":"a"}');
    expect(client.send).toHaveBeenCalledTimes(1);
  });

  it("refetches after the TTL", async () => {
    const clock = { now: 1_000 };
    const client = fakeClient('{"password":"a"}');
    const reader = createSecretReader({
      client: client as never,
      ttlMs: 5_000,
      now: () => clock.now,
    });

    await reader.getString("arn:secret");
    clock.now = 7_000;
    await reader.getString("arn:secret");
    expect(client.send).toHaveBeenCalledTimes(2);
  });

  it("shares one in-flight request for concurrent callers", async () => {
    let resolveSend!: (value: { SecretString: string }) => void;
    const client = {
      send: vi.fn(
        () =>
          new Promise<{ SecretString: string }>((resolve) => {
            resolveSend = resolve;
          }),
      ),
    };
    const reader = createSecretReader({ client: client as never, ttlMs: 5_000 });

    const first = reader.getString("arn:secret");
    const second = reader.getString("arn:secret");
    expect(client.send).toHaveBeenCalledTimes(1);
    resolveSend({ SecretString: "shared" });
    await expect(Promise.all([first, second])).resolves.toEqual(["shared", "shared"]);
  });

  it("does not cache a failed read", async () => {
    const client = fakeClient('{"password":"a"}', 1);
    const reader = createSecretReader({ client: client as never, ttlMs: 5_000 });

    await expect(reader.getString("arn:secret")).rejects.toThrow("boom");
    await expect(reader.getString("arn:secret")).resolves.toBe('{"password":"a"}');
    expect(client.send).toHaveBeenCalledTimes(2);
  });

  it("parses JSON secrets", async () => {
    const client = fakeClient('{"password":"secret"}');
    const reader = createSecretReader({ client: client as never });

    await expect(reader.getJson<{ password: string }>("arn:secret")).resolves.toEqual({
      password: "secret",
    });
  });
});
