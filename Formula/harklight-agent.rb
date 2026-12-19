class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.45"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.45/harklight-agent-0.2.45-aarch64-apple-darwin.tar.gz"
      sha256 "c3609d5b75021b6ea8176f499afc8b8c5a2d7bac3c10a0128cbf6cb59ba703f6"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.45/harklight-agent-0.2.45-x86_64-apple-darwin.tar.gz"
      sha256 "618595abbd9d30abe8e683648a056bc77235431e6b19057005a878b83a9f221d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.45/harklight-agent-0.2.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8312195acfd522cd338aacb180c7457e99f3141c7542974cad30afb8a0adff42"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.45/harklight-agent-0.2.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "900b2479687896b4e26296d9c40189652d6318f7b1e4ca3af9fb114bd4c947c9"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.45", shell_output("#{bin}/harklight-agent --version")
  end
end
