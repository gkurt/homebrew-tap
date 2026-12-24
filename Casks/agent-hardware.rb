# Written by agent-hardware's release workflow (scripts/homebrew-cask.ts): edits here are replaced.
cask "agent-hardware" do
  version "0.8.1"

  on_macos do
    sha256 "561b19c3d06f9ab00ef28d0ccca33303638bbe200b95de4f13f3d5b6059239b3"

    url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/AgentHardware-v#{version}-universal-apple-darwin.zip"

    app "AgentHardware.app"
    # The CLI stays inside the bundle: its signature and provisioning profile grant its
    # entitlements, and the link resolves to it there.
    binary "#{appdir}/AgentHardware.app/Contents/MacOS/agent-hardware"
  end
  on_linux do
    on_arm do
      sha256 "c5b2f3da030b6dce99941adc6e5432a27f03ce1b8c75aafe527823ff6aab1243"

      url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/agent-hardware-v#{version}-aarch64-unknown-linux-musl.tar.gz"
    end
    on_intel do
      sha256 "f07572e11a19694ef1faa99871c5c003e0a8d5264ab631dc6b2fcf8aa6ba616b"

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
