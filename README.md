# Kernel Skills

Official AI agent skills from the Kernel for installing useful skills for our CLI and SDKs that you can load into popular coding agents.

## Installation

### Claude Code

```bash
# Add the Kernel skills marketplace
/plugin marketplace add kernel/skills

# Install the CLI skill (includes kernel-auth)
/plugin install kernel-cli

# Install the SDK skills (TypeScript & Python)
/plugin install kernel-sdks

# Install the video generation skill
/plugin install generate-video
```

### Codex

```bash
# Add the Kernel plugin marketplace
codex plugin marketplace add kernel/skills

# Install one or more plugins
codex plugin add kernel-cli@kernel
codex plugin add kernel-sdks@kernel
codex plugin add generate-video@kernel
```

You can also install them from the Plugins Directory in the ChatGPT desktop app. Restart the app after adding the marketplace, open **Plugins** in Codex, and find the Kernel plugins under **Public**.

### Cursor

The Kernel plugin for Cursor lives in [kernel/cursor-plugin](https://github.com/kernel/cursor-plugin). It bundles Kernel's hosted MCP server with a skill for using its tools. See that repo's README for install steps.

### Grok Build

Install from the Grok Build plugin marketplace:

```bash
/plugin  # search "kernel" and install
```

The Grok plugin lives in [`grok/`](grok) and bundles Kernel's hosted MCP server with the [`kernel-mcp`](skills/kernel-mcp) skill for using its tools.

### Any Agent
```bash
npx skills add kernel/skills
```

### Manual Installation

```bash
git clone https://github.com/kernel/skills.git
cp -r skills/plugins/kernel-cli ~/.claude/skills/
cp -r skills/plugins/kernel-sdks ~/.claude/skills/
cp -r skills/plugins/generate-video ~/.claude/skills/
```

## Prerequisites

Before using these skills, ensure you have:

1. **Kernel CLI installed**:
   ```bash
   brew install kernel/tap/kernel
   ```

2. **Authenticated with Kernel**:
   ```bash
   export KERNEL_API_KEY=<api-key> or
   kernel login
   ```

Once installed, your coding agent will automatically know how to use Kernel.

## Available Skills

### kernel-cli

Command-line interface skills for using Kernel CLI commands.

| Skill | Description |
|-------|-------------|
| **kernel-cli** | Complete guide to Kernel CLI - cloud browser platform with automation, deployment, and management |
| **kernel-agent-browser** | Best practices for `agent-browser -p kernel` automation, bot detection handling, iframes, login persistence |
| **create-agent-site-skill** | Build a new site-specific automation skill backed by a Kernel cloud browser, using Kernel's own CLI primitives by default |
| **kernel-auth** | sign in to websites with per-user vault credentials (KERNEL-hosted collection or 1Password brokered approval) and save the session to a profile, with managed auth on top to run the login, track connection status, and try to refresh sessions between unattended runs |
| **profile-website-bot-detection** | Profile a website for bot detection vendors using stealth vs non-stealth Kernel browsers; compare effectiveness, identify vendor products, and check the config registry for a tested configuration |
| **debug-browser-session** | Systematically debug a Kernel browser session — VM issues, network errors, Chrome crashes, page-load failures, and live-view problems — using the Kernel CLI |
| **kernel-browser-telemetry** | Console, network, page, interaction, and operational events for a browser session — read historically or stream live to confirm state faster than screenshots alone |

### kernel-sdks

SDK skills for building browser automation with TypeScript and Python.

| Skill | Description |
|-------|-------------|
| **typescript-sdk** | Build automation with Kernel's Typescript SDK |
| **python-sdk** | Build automation with kernel's Python SDK |

### generate-video

Render smooth, deterministic MP4s from web scenes. No Kernel account required — just Chromium, Node, and ffmpeg.

| Skill | Description |
|-------|-------------|
| **generate-video** | Generate judder-free MP4 videos from web pages and animated visualizations: drive headless Chromium over CDP with an injected virtual clock, capture exact per-frame PNGs, encode with ffmpeg |

## Documentation

- [Kernel Documentation](https://www.kernel.sh/docs)
- [CLI Reference](https://www.kernel.sh/docs/reference/cli)
- [API Reference](https://www.kernel.sh/docs/api-reference)
- [Quickstart Guide](https://www.kernel.sh/docs/quickstart)

## Support

- [Discord Community](https://discord.gg/FBrveQRcud)
- [GitHub Issues](https://github.com/kernel/skills/issues)

## License
MIT
