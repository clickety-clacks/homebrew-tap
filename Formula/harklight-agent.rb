class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.53"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.53/harklight-agent-0.2.53-aarch64-apple-darwin.tar.gz"
      sha256 "5d884dfa984fa3c17e91a66151bf4e36a5316dca61b25976d5d7dc94d017ed2f"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.53/harklight-agent-0.2.53-x86_64-apple-darwin.tar.gz"
      sha256 "816747b4bcf4770399c2d04dc4c7455e254912149d5a6c4159725f13d1d5c12c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.53/harklight-agent-0.2.53-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c9851f9812675188fce6bc5bacfe9f818e124b06701a0b8ffddeecd817961bf"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.53/harklight-agent-0.2.53-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f72363896b1218ed32c71c7397c17dc1352b74fafcc4f957913ddcc1c2fa8e41"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.53", shell_output("#{bin}/harklight-agent --version")
  end
end
