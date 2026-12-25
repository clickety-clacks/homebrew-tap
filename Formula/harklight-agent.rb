class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.52"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.52/harklight-agent-0.2.52-aarch64-apple-darwin.tar.gz"
      sha256 "f7eda8f4619ee34f474875d1a2ad5750c6115495baf3d5d09e71fb78fcb84f0b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.52/harklight-agent-0.2.52-x86_64-apple-darwin.tar.gz"
      sha256 "b06cf4082093e3be521f82b52cc32c28086c99c15032d8363df177d11b5bc623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.52/harklight-agent-0.2.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb22fe7cf73cbcda0eb1cd039d38f9914fea13448cd1ab85d9c8f7bb55213e49"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.52/harklight-agent-0.2.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25f52056b11e64f855d2fdde214cbd441ded3e5d01d6aa4f6c29662f88f11ade"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.52", shell_output("#{bin}/harklight-agent --version")
  end
end
