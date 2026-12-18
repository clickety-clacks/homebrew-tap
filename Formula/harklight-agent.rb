class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.43"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.43/harklight-agent-0.2.43-aarch64-apple-darwin.tar.gz"
      sha256 "10ac238b019449745dda7b88a4feb7a2ff5d4a7b66c8ab8815d222b410b3bb9b"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.43/harklight-agent-0.2.43-x86_64-apple-darwin.tar.gz"
      sha256 "8f649b02dec514516782f2a7b3affbfc5370cd74ab42d2905e16d34be330f4ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.43/harklight-agent-0.2.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d9d19125dc2159cf754d1591d4ce441676821595a6ed269b40893590ec5aabf"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.43/harklight-agent-0.2.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b50d8d9ca3af746d1ade6c4bdffd669e8bf68fc57ce8811cc1e32c810e6fdb9e"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.43", shell_output("#{bin}/harklight-agent --version")
  end
end
