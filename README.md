# gkurt/tap

Homebrew casks for [agent-hardware](https://github.com/gkurt/agent-hardware), on macOS and Linux.

```sh
brew install --cask gkurt/tap/agent-hardware
agent-hardware status
```

On macOS it installs the notarized `AgentHardware.app` into /Applications and links the CLI
inside it. On Linux it links the static binary. Then `sudo agent-hardware setup` once, for the
backends that need it. Run `sudo agent-hardware teardown` before uninstalling.

The cask is written by agent-hardware's release workflow for each release. Don't edit it here.
