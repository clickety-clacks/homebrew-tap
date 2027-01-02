class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.64"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.64/harklight-agent-0.2.64-aarch64-apple-darwin.tar.gz"
      sha256 "bf9436b73d863af0332cafc0f2110f3de11858dfe85dd04b893fdf88d9e50711"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.64/harklight-agent-0.2.64-x86_64-apple-darwin.tar.gz"
      sha256 "b3d3b706ec9782a494c2050ba886900a107db4ab4a0b2272cd9a91f9a91d4f5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.64/harklight-agent-0.2.64-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f24f5e91e1cc371b6954046296e1bfe682e32fc9fba9589a917990345ce1b36"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.64/harklight-agent-0.2.64-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed818c0098499948f67e2a0c1e9e72aab71284e4b98ec967bffa12cc23b3bedc"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.64", shell_output("#{bin}/harklight-agent --version")
  end
end
