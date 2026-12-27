class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.55"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.55/harklight-agent-0.2.55-aarch64-apple-darwin.tar.gz"
      sha256 "05d8d0d6f1c8501a6078d859808cd51ffd85d8d95f03daab9607fb3a226f4db7"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.55/harklight-agent-0.2.55-x86_64-apple-darwin.tar.gz"
      sha256 "c8696056992a8f4a1b651160df594cc566fd0a960b09db9e342d1920c6165f7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.55/harklight-agent-0.2.55-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fabc9879291177ed23d750f1cc17fbf72913a4c6439df2eea2a8a1911279c7b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.55/harklight-agent-0.2.55-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d315b5c4c6f6a0359d45e8ef036264d05f1a846012947eb8870248a44772c680"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.55", shell_output("#{bin}/harklight-agent --version")
  end
end
