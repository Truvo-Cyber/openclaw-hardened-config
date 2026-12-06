# openclaw-hardened-config

Sanitized configs, a check script and findings from Truvo Cyber's OpenClaw security lab. The lab ran OpenClaw in a
macOS virtual machine (Lume) on a Mac mini, with Slack in Socket Mode and models on Google Vertex AI.

Maintained by [Truvo Cyber](https://truvocyber.com). Not affiliated with the OpenClaw project.

## What a default install allows, in three commands

```bash
git clone https://github.com/Truvo-Cyber/openclaw-hardened-config && cd openclaw-hardened-config
scripts/check-default-install.sh /path/to/openclaw
```

The script runs the OpenClaw CLI with a throwaway HOME, so no existing config or secret is read, and it makes no
model call. It prints the version, the sandbox mode, the command-approval policy, the Code Mode and discovery
settings, and the output of `openclaw security audit`.

## What the output looks like

Real output of `scripts/check-default-install.sh` on a clean OpenClaw 2026.12.1 install (2026-12-02). Highlighted lines are the ones that matter.

![Sandbox mode off, exec allowed, command approvals full with no prompts](docs/screenshots/default-install-2026.12.1-sandbox-exec.png)

![security audit on a bare install: 1 critical, 2 warn, 1 info](docs/screenshots/default-install-2026.12.1-audit.png)

## Results on a clean install (2026-12-02, repeated on 2026.12.3 on 2026-12-06)

| Check | OpenClaw 2026.10.7 | OpenClaw 2026.12.1 and 2026.12.3 |
|---|---|---|
| Sandbox mode | off | off |
| Command approvals | full, no approval prompts | full, no approval prompts |
| `exec` allowed by default | yes | yes |
| Default `security audit` | 1 critical, 2 warn | 1 critical, 2 warn |

Details, what was not re-tested and the caveats are in [docs/findings.md](docs/findings.md).

## What is in the repo

| Path | What |
|---|---|
| `configs/01-tools-messaging-only.json5` | Messaging-only tool profile, shell, file and web tools denied, Code Mode off |
| `configs/02-discovery-off.json5` | Bonjour (mDNS) discovery off |
| `configs/03-slack-dm-only.json5` | Slack Socket Mode, DMs only, one allowlisted member |
| `configs/slack-app-manifest.json` | Slack app with five bot scopes and one event |
| `configs/vm-sshd-050-openclaw-lab.conf` | VM SSH: key only, from the host only |
| `configs/mac-firewall.sh` | Host firewall on, stealth mode, Lume blocked inbound (needs sudo, review first) |
| `configs/openclaw-wrapper.sh` | Exports Google credentials before starting OpenClaw |
| `scripts/check-default-install.sh` | The check described above |
| `docs/findings.md` | Findings from both test rounds |
| `docs/threat-model-template.md` | Template to fill in before the agent touches real data |
| `diagrams/` | Settings map and reference architecture (`.drawio` and `.png`) |

Replace every `<placeholder>` before use.

## Read more

- [OpenClaw Security Audit: What We Found in a Default Install](https://truvocyber.com/blog/openclaw-security-audit-default-install)
- [How to Set Up OpenClaw Safely on a Mac](https://truvocyber.com/blog/set-up-openclaw-safely-mac)
- [OpenClaw Best Practices: A 15-Point Security Checklist](https://truvocyber.com/blog/openclaw-security-best-practices)
- [OpenClaw Security: Risks and How to Run It Securely](https://truvocyber.com/blog/openclaw-security)

## Limits

One lab, one operator, one hardening path. This is not a certification and not a guarantee. Re-run the checks
after every OpenClaw upgrade, and check the tool list in a fresh session (`--session-id`).

Issues and corrections are welcome. License: MIT.
