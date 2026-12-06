# Findings: what a default OpenClaw install allows

Two test rounds. Round 1 was a build in a macOS virtual machine (Lume) on 2026-10-23 to 2026-10-25 on
OpenClaw 2026.10.7. Round 2 re-ran what can be checked without a model call on a clean install of
OpenClaw 2026.12.1 on 2026-12-02. Write-ups: see the links in the README.

## Round 2: default install, 2026.10.7 vs 2026.12.1 and 2026.12.3

Run `scripts/check-default-install.sh <path-to-openclaw>`. It uses a throwaway HOME, so no real config is read.

| Check | 2026.10.7 | 2026.12.1 and 2026.12.3 |
|---|---|---|
| Sandbox mode (`openclaw sandbox explain`) | `mode: off` | `mode: off` |
| Command approvals (`openclaw exec-policy show`) | `auto · full · no approval prompts · fallback deny` | same |
| `exec` and `process` in the default allowed tools | yes | yes |
| Other default allowed tools | `read, ls, write, edit, apply_patch, view_image, sessions_*` | same, plus `github_read`, `github_search`, `github_publish` |
| `tools.elevated` | enabled | enabled |
| `tools.codeMode` | unset (runtime default) | unset (runtime default) |
| `discovery` | unset (runtime default) | unset (runtime default) |
| `openclaw security audit` on a bare install | 1 critical, 2 warn, 1 info | 1 critical, 2 warn, 1 info |
| Audit findings | `gateway.loopback_no_auth`, `gateway.trusted_proxies_missing`, `gateway.http.no_auth` | same |
| Attack surface summary | `browser control: enabled`, `tools.elevated: enabled` | same |

The 2026.12.1 column was re-run on 2026.12.3 on 2026-12-06 with identical output (only the version and build hash differ).

Caveat: the throwaway HOME never ran `openclaw onboard`, so the gateway auth findings describe a bare install,
not a configured one.

## Not re-tested in round 2

- **Code Mode with a model.** Round 1 saw `exec` offered through Code Mode with shell tools denied, until
  `tools.codeMode.enabled` was set to `false`. Seeing the tool list a model gets needs a model call, and round 2
  made none. The Code Mode docs on 2026-12-02 still describe the `"auto"` tier and warn that Node's `node:vm`
  "is not a security boundary".
- **Bonjour (mDNS) advertising.** It needs a running gateway. The 2026.11.5-beta.4 release notes mention restoring
  Bonjour discovery in npm installations, so check your own install.
- **Host findings** (Lume VNC on all interfaces, macOS firewall off by default). They depend on your Lume and
  macOS versions, not on OpenClaw.

## Round 1 findings (2026.10.7, October 2026)

1. A bare test run gave the model an `exec` tool and about 40 other tools reachable through it.
2. With shell tools denied, Code Mode still offered `exec` on a `node:vm` executor. Fixed with
   `tools.codeMode.enabled: false`, confirmed in a fresh session (`--session-id`).
3. The gateway advertised itself on the LAN over Bonjour until `discovery.mdns.mode: off`.
4. Lume's VNC server listened on all host interfaces with no bind option (upstream issue:
   https://github.com/trycua/cua/issues/3878). `lume ls` displayed 127.0.0.1, which was misleading.
5. The Mac's application firewall was off (the macOS default). Enabled with stealth mode and Lume blocked inbound.
6. OpenClaw's secret store is an unencrypted SQLite file readable by the user that runs the gateway. Protection
   was the VM boundary.

Smaller notes: OpenClaw dropped `GOOGLE_APPLICATION_CREDENTIALS` from `env.vars` (see `configs/openclaw-wrapper.sh`),
and a Slack app settings screenshot showed the legacy Verification Token in plain text (unused in Socket Mode).

## What these results do not show

This is one lab, one operator and one hardening path. It is not a certification and not a guarantee of
security. Re-run the checks after every upgrade.
