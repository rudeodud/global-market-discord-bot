import assert from "node:assert/strict";
import test from "node:test";

import { handler } from "../src/interactions/handler.mjs";

test("returns the initial service status", async () => {
  const response = await handler();
  const body = JSON.parse(response.body);

  assert.equal(response.statusCode, 200);
  assert.equal(body.status, "ready");
});
