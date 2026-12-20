class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.48/harklight-agent-0.2.48-aarch64-apple-darwin.tar.gz"
      sha256 "903dc60ada57bd9087b0650da3bce0614b8976402562098b6a01433d3e3c97e1"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.48/harklight-agent-0.2.48-x86_64-apple-darwin.tar.gz"
      sha256 "6cd5c839e19182c2c8f2c0ef63b654efed0e4f2058a713a51b262735b419112e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.48/harklight-agent-0.2.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fefb0b64c79b1947f143db6aa4ffee58cc1b5ecddd7450d218b62a59821b0f10"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.48/harklight-agent-0.2.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27b7a5475c7e5cc09543bdec7edda4cd21ac3a8343d6e704aadc8380f864fb59"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.48", shell_output("#{bin}/harklight-agent --version")
  end
end
