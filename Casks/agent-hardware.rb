# Written by agent-hardware's release workflow (scripts/homebrew-cask.ts): edits here are replaced.
cask "agent-hardware" do
  version "0.7.0"

  on_macos do
    sha256 "aa831eccfae6bef378a2cf473e7c568a4b068b5692fab32587d62db20e644232"

    url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/AgentHardware-v#{version}-universal-apple-darwin.zip"

    app "AgentHardware.app"
    # The CLI stays inside the bundle: its signature and provisioning profile grant its
    # entitlements, and the link resolves to it there.
    binary "#{appdir}/AgentHardware.app/Contents/MacOS/agent-hardware"
  end
  on_linux do
    on_arm do
      sha256 "0f566a76947203357c0552ccd48df1aea117d1dbfddf6c51b92ac86f870ef31a"

      url "https://github.com/gkurt/agent-hardware/releases/download/v#{version}/agent-hardware-v#{version}-aarch64-unknown-linux-musl.tar.gz"
    end
    on_intel do
      sha256 "99156b76fa82ec2ab9ad2363225dd7464ad2c5c595ae4f35b592037a4b3d3f4d"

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
