class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.50"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.50/harklight-agent-0.2.50-aarch64-apple-darwin.tar.gz"
      sha256 "ef04ed0d2d5bb52f42d0484300783d699492e4b338854eb6414ce809d32b85a6"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.50/harklight-agent-0.2.50-x86_64-apple-darwin.tar.gz"
      sha256 "b092b9074620eefffe47339be8c62a4298909da1ca1e95a09fea65192bc7f972"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.50/harklight-agent-0.2.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad960f171f8fdd1c0abd0c533f2c561cf0783ba3a200decb3e7c50bd70ee7462"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.50/harklight-agent-0.2.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f41c19f83ce6bd7ae19f64a320d0b1d3f5cada5f2b2fe39bf016281cb2c7863"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.50", shell_output("#{bin}/harklight-agent --version")
  end
end
