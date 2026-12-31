class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.60"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.60/harklight-agent-0.2.60-aarch64-apple-darwin.tar.gz"
      sha256 "5310cbc0b7d724ff09536889061196a947afae11e7e26b76dd1e53ad1e86712a"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.60/harklight-agent-0.2.60-x86_64-apple-darwin.tar.gz"
      sha256 "ca848a88ead2a6ae475819c8e782cd702b7c37738010fdce6c31d117cd726e9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.60/harklight-agent-0.2.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e2240ef6bc44a4c8652c181ccc59cce6e4884ca25719ebc28c2c2ab5a82d576"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.60/harklight-agent-0.2.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b156abcb7a75ea86781151518540068112b57647099a40d0c0628dff88388853"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.60", shell_output("#{bin}/harklight-agent --version")
  end
end
