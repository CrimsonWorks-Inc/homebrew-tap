class AgentVault < Formula
  desc "Zero-trust local credential proxy for LLM agents"
  homepage "https://github.com/CrimsonWorks-Inc/agent-vault"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.1/agent-vault-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "1c08d43ed08215b2ad0a5e462e8cc894bee9394c0d3adc3f5db9d4904b6b6f06"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.1/agent-vault-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "92586744dd566087a46dc5e4ee6e55be12667d4cf40efbf9e836492e4f8556be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.1/agent-vault-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24868bcb8b321226f1d3f5df9f070061d2bdf17bb514ebb5a72dfb148c93bdbb"
    end
    on_intel do
      url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v0.9.1/agent-vault-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9555a693a8d6f3e5cd5762c033eceb236f80c13e3fcc3ea58e19412c4f6921f8"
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
