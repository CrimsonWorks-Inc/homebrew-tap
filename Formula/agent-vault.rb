class AgentVault < Formula
  desc "Zero-trust local credential proxy for LLM agents"
  homepage "https://github.com/CrimsonWorks-Inc/agent-vault"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.0/agent-vault-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "8144c76e7712bed11cfde5bb582010437511ec1b7d9a052177d83ce6f959f706"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.0/agent-vault-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "d290a83fd3ff1322dd63d7639f0601dff8634e2b76b6e63585529bef7bd80d33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.0/agent-vault-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3f749df82fb7f3aa1d3c258b296aa32bf58f40f20668bd949aa7e7c7a71da00"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.0/agent-vault-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81516cf6976c5a50baf0da3a61f86c4eb440c86d65826a386deb474211dd26af"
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
