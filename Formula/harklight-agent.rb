class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.47"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.47/harklight-agent-0.2.47-aarch64-apple-darwin.tar.gz"
      sha256 "b8f4fa9239f01b60fd7e662723386863ba689c0c818cf7edd111c4a7cb33d99f"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.47/harklight-agent-0.2.47-x86_64-apple-darwin.tar.gz"
      sha256 "daed8f567633ceb226ff22e06feadd6342f23ca220a603f6c147d79f8952bb86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.47/harklight-agent-0.2.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bc46d1f85f6bd2c00931f38b44fa22f2dfcd406d3ed060f1758a230c2d8b9a3"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.47/harklight-agent-0.2.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4de11f2692240450d17b06112ac43100264332d9b37aa08c2f6a390aecc5de1"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.47", shell_output("#{bin}/harklight-agent --version")
  end
end
