class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.51"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.51/harklight-agent-0.2.51-aarch64-apple-darwin.tar.gz"
      sha256 "7648e35d4119cb5f9124db88318a022e4c9ade66238de233c8fc0a52f71b5c0e"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.51/harklight-agent-0.2.51-x86_64-apple-darwin.tar.gz"
      sha256 "b5c8aeae20d0c950c8c80aab51a19bf4d18e12bd458e9febec599053dc91cce2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.51/harklight-agent-0.2.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a4623f5d8d639177413e0b50143700615020240e1a000629d73cd20e2410c2a"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.51/harklight-agent-0.2.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01d1bf7bec35d1c71d933a8b33b1f07e1123c68f0f1009ea3df8fc2dc79bf3b4"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.51", shell_output("#{bin}/harklight-agent --version")
  end
end
