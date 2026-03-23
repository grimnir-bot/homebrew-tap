# Homebrew Tap

Homebrew formulas for Magnus Gille's open source tools.

## Installation

```bash
brew tap Magnus-Gille/tap
```

## Available Formulas

| Formula | Description |
|---------|-------------|
| `attention-thief-catcher` | Diagnoses macOS focus-stealing bugs by logging window focus changes |
| `claude-code-energy-monitor` | Real-time token usage and energy estimates for Claude Code sessions |

### attention-thief-catcher

```bash
brew install Magnus-Gille/tap/attention-thief-catcher
```

Single-file Swift daemon that monitors macOS accessibility events to identify which applications are stealing window focus. Zero dependencies beyond macOS system frameworks.

### claude-code-energy-monitor

```bash
brew install Magnus-Gille/tap/claude-code-energy-monitor
```

Python statusline tool that tracks Claude Code token usage and provides order-of-magnitude energy consumption estimates. Uses only Python standard library.

## Note

This tap is currently hosted under `grimnir-bot` and will be transferred to `Magnus-Gille` once repo ownership is arranged.
