class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.56"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.56/harklight-agent-0.2.56-aarch64-apple-darwin.tar.gz"
      sha256 "d53af72d61bcbf2beb8d6a70b4331220df97ebb7ec4c6c7a11e5659c64b68873"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.56/harklight-agent-0.2.56-x86_64-apple-darwin.tar.gz"
      sha256 "ef3e16e81e1c9f6eb60b3c40babdd0bca0a2d0c0b33eff99b4c0d6285eecda52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.56/harklight-agent-0.2.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85c5c3d0068ef90631dcaf045822e3e64824ffd15faa6d7543243d901f18980d"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.56/harklight-agent-0.2.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "173752455c566bdc56cb61bdb694c74f712039ab7b3983d28f59192b27c1fdaf"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.56", shell_output("#{bin}/harklight-agent --version")
  end
end
