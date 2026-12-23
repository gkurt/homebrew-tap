# Written by agent-hardware's release workflow (scripts/homebrew-cask.ts): edits here are replaced.
cask "agent-hardware" do
  version "0.8.0"

  on_macos do
    sha256 "9cf2463f48077435cc2312779e954604cdc34122a93af8311ccf9988542f0686"

    url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/AgentHardware-v#{version}-universal-apple-darwin.zip"

    app "AgentHardware.app"
    # The CLI stays inside the bundle: its signature and provisioning profile grant its
    # entitlements, and the link resolves to it there.
    binary "#{appdir}/AgentHardware.app/Contents/MacOS/agent-hardware"
  end
  on_linux do
    on_arm do
      sha256 "eaf0bbdbde965f7ab0438e908b4f5cec63d74399328d7152c3812f07aa22d219"

      url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/agent-hardware-v#{version}-aarch64-unknown-linux-musl.tar.gz"
    end
    on_intel do
      sha256 "e30f769c8d39c813eb370ceb9b303116f25bc8824955d495044cfd125b15d2f3"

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
