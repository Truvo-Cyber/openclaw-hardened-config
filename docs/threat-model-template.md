# Threat model template: single-user OpenClaw agent

Fill this in before the agent touches real data. Keep the filled copy outside this repo.

## What the agent can reach

| Credential | Scope | Where it is stored | How to revoke (and how long it takes) |
|---|---|---|---|
| Model provider key or service account | one role only, spend cap set | <path, mode 0600> | <console path> |
| Chat app tokens | DM only, one allowlisted member | OpenClaw secret store | <app settings path> |
| Gateway token | local clients | OpenClaw secret store | <command> |
| Data connectors (calendar, mail, CRM, tickets) | read-only unless a use case needs write | <where> | <where> |

## What it cannot reach

List the host files, repos, accounts and actions that are out of scope, and how each is enforced
(deny list, network, account permissions).

## Network exposure

- Gateway bound to loopback. Bonjour off.
- Chat app in Socket Mode (outbound only), no inbound port.
- VM SSH: key only, one user, from the host only.
- Host firewall on, stealth mode on, VM tooling blocked inbound.

## Accepted risks

Write each one down with the reason you accept it (for example autologin needed for a LaunchAgent, or the
agent reading content that can carry instructions).

## Top risks and mitigations

1. Prompt injection through content the agent reads.
2. Token theft from the host or VM.
3. Runaway model spend.
4. Gateway reachable from the network.
5. The agent gains a code-execution tool after an update or config change. Re-check the tool list in a fresh
   session after every upgrade.

## Kill switch (rehearse it, and time it)

1. Stop the service so it does not restart at login, then stop the VM.
2. Revoke every credential in the table above.
3. Restore a known-good snapshot before any restart.
