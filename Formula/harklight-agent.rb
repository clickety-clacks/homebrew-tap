class HarklightAgent < Formula
  desc "Send request-bound Harklight conversations and listen for replies"
  homepage "https://github.com/clickety-clacks/harklight-agent"
  version "0.2.54"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.54/harklight-agent-0.2.54-aarch64-apple-darwin.tar.gz"
      sha256 "83aada473120cd181e728340e5eeaff15954083a81c6713931b661f576fabdba"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.54/harklight-agent-0.2.54-x86_64-apple-darwin.tar.gz"
      sha256 "6f23bc22bb2a7bba96d2e79167c0755fe00dc351087cdd423c4ca79f06d58446"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.54/harklight-agent-0.2.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7e9f44419eaa6badabf81a0b9a60ec78484b47968d2905098acfc709f1c0505"
    end
    on_intel do
      url "https://github.com/clickety-clacks/harklight-agent/releases/download/v0.2.54/harklight-agent-0.2.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59f1a8caf34cf1ed78c225d664b246109b1c14987366016440d7e492a8721de8"
    end
  end

  def install
    bin.install "harklight-agent"
    doc.install "README.md", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "harklight-agent 0.2.54", shell_output("#{bin}/harklight-agent --version")
  end
end
