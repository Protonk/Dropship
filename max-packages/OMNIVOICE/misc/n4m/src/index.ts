/**
 * Node for Max entrypoint.
 * Max exposes this API as "max-api" when running under [node.script].
 * Docs: https://docs.cycling74.com/apiref/nodeformax/  (runtime also auto-provides the module)
 */
const maxAPI = require("max-api");

maxAPI.post("n4m starter loaded (TypeScript -> dist/index.js).", maxAPI.POST_LEVELS.INFO);

// "ping ..." -> logs + outlets ["pong", ...args]
maxAPI.addHandler("ping", (...args: any[]) => {
  maxAPI.post(`pong ${JSON.stringify(args)}`, maxAPI.POST_LEVELS.INFO);
  maxAPI.outlet(["pong", ...args]);
});

// "echo ..." -> outlets args unchanged
maxAPI.addHandler("echo", (...args: any[]) => {
  maxAPI.outlet(args);
});
