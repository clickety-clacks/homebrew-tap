class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.46"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.46/harklight-agent-0.2.46-aarch64-apple-darwin.tar.gz"
      sha256 "b12022f921f99533ca4e7a301a240a917ef4a6ecca7c4adc04807f112a56cd7b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.46/harklight-agent-0.2.46-x86_64-apple-darwin.tar.gz"
      sha256 "1cf8e3158333a53afdab992b07e410dfcea2ddf39b9edb3707fa3d1b1a39910b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.46/harklight-agent-0.2.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0700a86c23d035d136b205b46a464526fbb98178a0c28254fad7bb0d7fed6447"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.46/harklight-agent-0.2.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4411aa22ebd288af904787ab24038645b08b2ee2a39cd460c4d6f295be20d19e"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.46", shell_output("#{bin}/harklight-agent --version")
  end
end
