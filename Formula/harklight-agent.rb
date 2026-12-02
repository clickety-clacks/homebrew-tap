class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.13/harklight-agent-0.2.13-aarch64-apple-darwin.tar.gz"
      sha256 "9c3b1c9621d9f322c029618a8d9313960ccb4d874a143ab469a2b86f004cfb49"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.13/harklight-agent-0.2.13-x86_64-apple-darwin.tar.gz"
      sha256 "fd31a64ca1e2cf6fccab1e74c4610293a5802a1a8a8bf3402f0df97fd6fbfb10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.13/harklight-agent-0.2.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28a9feb6f5a345c262ee3fd4a426300684cd06fb9d320a08f40f51154ccf6152"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.13/harklight-agent-0.2.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "199a265cdc8f1e5a9f3f61ce1d2ac930383128baac3a08e4b9d33d4418f2c8c6"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.13", shell_output("#{bin}/harklight-agent --version")
  end
end
