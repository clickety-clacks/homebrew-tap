class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.63"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.63/harklight-agent-0.2.63-aarch64-apple-darwin.tar.gz"
      sha256 "a0262c1740ab31d0b74847118b1f6094bfd6d786ada5233efa036f4e9f066f9d"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.63/harklight-agent-0.2.63-x86_64-apple-darwin.tar.gz"
      sha256 "49c8d54c0807391d286b40f25a213d33ef44d1e05215365a41ef89565e909b58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.63/harklight-agent-0.2.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bacfcc841609effcaa45304ad2c7408f075f2540063bfc11b6008bee5e5ebd93"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.63/harklight-agent-0.2.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60d4c92a59f6d7a1e5234462d01f3820f1b55193a25e530d36a3072acb86e856"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.63", shell_output("#{bin}/harklight-agent --version")
  end
end
