class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.62"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.62/harklight-agent-0.2.62-aarch64-apple-darwin.tar.gz"
      sha256 "2213840a988b8f9d052503af342d592237501c864c44a9928cccdef8d1a56c84"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.62/harklight-agent-0.2.62-x86_64-apple-darwin.tar.gz"
      sha256 "d1a6973ab3370a0edcfe36d08962d0e14730caef1e4bea07215139bc06d9d217"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.62/harklight-agent-0.2.62-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "624394ffcbc0da44d2420bc64955c50b7e4f0b50cd74771769bb05fa78d17db1"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.62/harklight-agent-0.2.62-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fab7936a4a5d65b8de7a96017cf76d6d3b8ba63d81074f5d9f7e5ff2da9aee0"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.62", shell_output("#{bin}/harklight-agent --version")
  end
end
