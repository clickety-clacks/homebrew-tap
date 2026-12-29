class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.57"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.57/harklight-agent-0.2.57-aarch64-apple-darwin.tar.gz"
      sha256 "a03abf6f48dfa8f0b3d7e6b9eb6cd647094dc5ac0060065dea341a0f7b311ffd"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.57/harklight-agent-0.2.57-x86_64-apple-darwin.tar.gz"
      sha256 "64350a4c8c9ddb549c90628a742b53eea71aa1831e765f926e4cbcc6428e9953"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.57/harklight-agent-0.2.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "386e3731f288c9c75170ab436aaf774c65ba473001a48c40dcaca5e79ca2157b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.57/harklight-agent-0.2.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92c7f41961b289b93d9bf9c32de53a5f0129b804b24290efffbda77edc395ce5"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.57", shell_output("#{bin}/harklight-agent --version")
  end
end
