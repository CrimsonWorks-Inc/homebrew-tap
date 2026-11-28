class AgentVault < Formula
  desc "Zero-trust local credential proxy for LLM agents"
  homepage "https://github.com/CrimsonWorks-Inc/agent-vault"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.7.0/agent-vault-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e07de71e151ff38c75123742bd513827c91129278c292d160305f10d2f6fd9a"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.7.0/agent-vault-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "3bfa1b92fa34896b39c2d99b7e399ea0c9496f154d938d8317f9f6f45218bfe8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.7.0/agent-vault-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbd858076753bd49dd4bc65b756ae5eff6635074ad30ff120a847e1841599af6"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.7.0/agent-vault-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2410fc5aba887962c6d90d05e2fcc7e53ff9f29f18e589cbb68c167a9884ffb8"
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
