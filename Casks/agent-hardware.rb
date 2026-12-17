# Written by agent-hardware's release workflow (scripts/homebrew-cask.ts): edits here are replaced.
cask "agent-hardware" do
  version "0.6.0"

  on_macos do
    sha256 "7088c833a9934bf400ada45236af31ee45b862ba999f24a27c6fda9e3bf2ff3c"

    url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/AgentHardware-v#{version}-universal-apple-darwin.zip"

    app "AgentHardware.app"
    # The CLI stays inside the bundle: its signature and provisioning profile grant its
    # entitlements, and the link resolves to it there.
    binary "#{appdir}/AgentHardware.app/Contents/MacOS/agent-hardware"
  end
  on_linux do
    on_arm do
      sha256 "e7240e71d79cf7657d55bfebd16e40ee043936f72c5298f19217f024caf07e82"

      url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/agent-hardware-v#{version}-aarch64-unknown-linux-musl.tar.gz"
    end
    on_intel do
      sha256 "2101d96ffac5dd6aed8f4eb9e41e712744ca9391211cf18db98eac3fe094e595"

      url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/agent-hardware-v#{version}-x86_64-unknown-linux-musl.tar.gz"
    end

    binary "agent-hardware"
  end

  name "agent-hardware"
  desc "Virtual peripherals for AI agents"
  homepage "https://github.com/gkurt/agent-hardware"

  livecheck do
    url :url
    strategy :github_latest
  end

  caveats <<~EOS
    The most faithful backends need a one-time setup (--print shows what it would do):
      sudo agent-hardware setup
    `agent-hardware status` says what works here. Rerun setup after upgrading.

    Before uninstalling, undo it:
      sudo agent-hardware teardown
  EOS
end
