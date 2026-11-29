class AgentVault < Formula
  desc "Zero-trust local credential proxy for LLM agents"
  homepage "https://github.com/CrimsonWorks-Inc/agent-vault"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.8.0/agent-vault-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "12ae393e11f3be5dff898279f59d9999942ac9c19ad7599de4ae0c0666dfcca8"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.8.0/agent-vault-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4718361cc820054ea0dd4e84ccccb4a5fde7720ae8a03f40b5b94d99d86643d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.8.0/agent-vault-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2e1c0c468e9c598edf0c228f663e1b2abe945e03c432fd79c85a1ea1ae4b21e"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.8.0/agent-vault-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5946643caf1bf53ce0480399b51f45b205d79227df4605610dfc5ab11d16170a"
    end
  end

  def install
    bin.install "bin/agent-vault", "bin/agent-vault-daemon", "bin/agent-vault-setup"
    bin.install_symlink "agent-vault" => "av"
  end

  def caveats
    <<~EOS
      agent-vault keeps its vault under a separate system user, so an agent
      running as you cannot read it. One privileged step sets that up; it
      shows the plan and asks before running sudo:

        agent-vault setup

      Upgrading later:

        brew upgrade agent-vault && agent-vault upgrade

      upgrade installs this release into the root-owned service; it asks
      for your password (or Touch ID) each time.
    EOS
  end

  test do
    assert_match "agent-vault", shell_output("#{bin}/agent-vault help")
  end
end
