export const handler = async () => ({
  statusCode: 200,
  headers: {
    "content-type": "application/json",
  },
  body: JSON.stringify({
    service: "global-market-discord-bot",
    status: "ready",
  }),
});
