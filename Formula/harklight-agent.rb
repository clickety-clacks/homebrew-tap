class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.58"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.58/harklight-agent-0.2.58-aarch64-apple-darwin.tar.gz"
      sha256 "e5a018b0981986907d0a6f7d0f63cca35f015ed658212c893baaca2c10c3a3ed"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.58/harklight-agent-0.2.58-x86_64-apple-darwin.tar.gz"
      sha256 "e41c5ccb843664225d1ea4c9ee6354e85d0686d19580b3f30b710ed627d3b1bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.58/harklight-agent-0.2.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f31542c9a20c2d76f37a5185309338d614abcd46bd21c8890b0edcf05a8cded"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.58/harklight-agent-0.2.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e13a9dfb1c8107712f8c29f4a84154259b320c34d1476f2b2470e5d03050634f"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.58", shell_output("#{bin}/harklight-agent --version")
  end
end
