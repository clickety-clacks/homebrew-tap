class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.44"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.44/harklight-agent-0.2.44-aarch64-apple-darwin.tar.gz"
      sha256 "5d391ce453b355ba8e40d124374f65ab511d1641ec23906d0ec7df4138ff50f1"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.44/harklight-agent-0.2.44-x86_64-apple-darwin.tar.gz"
      sha256 "af00e1f9dfcea1da24c9dc916b1d98460be8a4daacd4febb93182a170657df7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.44/harklight-agent-0.2.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e12c092db42f7e06687765333834a60573230eee02ef92245727c26e0d78d91"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.44/harklight-agent-0.2.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e146b631d2f5d14c7f796f62a2e8d1d910ad69bc544ffb1a4d6ee2b29a44988"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.44", shell_output("#{bin}/harklight-agent --version")
  end
end
