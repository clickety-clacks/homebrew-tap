class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.61"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.61/harklight-agent-0.2.61-aarch64-apple-darwin.tar.gz"
      sha256 "0d6a5bb8fc2bedcc68abfad1b78f85d4a2de5200788a608b9db70754e1cd3305"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.61/harklight-agent-0.2.61-x86_64-apple-darwin.tar.gz"
      sha256 "9e6f98a0f5591d8d9489c442d69d26d3ea011923af4a4394ae4cf27ba83405b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.61/harklight-agent-0.2.61-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8ad10697e374f19db70d7ae6855a5032ef60b07b8f8c1832015882fbc7a5e94"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.61/harklight-agent-0.2.61-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b62c87b2c14a055d7527c13eda617d1b75de36560f5b9dad5fa6b3eb619f3be"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.61", shell_output("#{bin}/harklight-agent --version")
  end
end
