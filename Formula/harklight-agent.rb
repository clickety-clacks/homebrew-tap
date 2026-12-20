class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.49"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.49/harklight-agent-0.2.49-aarch64-apple-darwin.tar.gz"
      sha256 "3b140efa24561a0f183ca40e62a2cc7f43fca94b14cf0bf52abc8401d0b72671"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.49/harklight-agent-0.2.49-x86_64-apple-darwin.tar.gz"
      sha256 "489499a459c2f95ec11ff4fb458d1f7990e8a5bf91f91e37696fb7b0b90e3d57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.49/harklight-agent-0.2.49-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b624e3a5b6b0ce13674840c216cd0a10f032225775cdc516acfb1c913b19ed9b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.49/harklight-agent-0.2.49-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac23f946e100211a7e4a114fabd4bcf29e3b9a141fadcb487d44aaa286de9667"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.49", shell_output("#{bin}/harklight-agent --version")
  end
end
