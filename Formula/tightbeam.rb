class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8456

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8456/tightbeam-0.1.18-darwin-aarch64-3b7758b.tgz"
    sha256 "bc41f8166c89201e710c6d9a1c2dfeec5ca091d84ed1f7804fd71596966fa9fe"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8456/tightbeam-0.1.18-linux-x86_64-3b7758b.tgz"
    sha256 "b8ed91ec88d48ec4ff34bdf751faf5ed40a9e7864244d629b1ea86b1f9ceb25d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/tightbeam"
  end

  def caveats
    "Run tightbeam setup to configure Tightbeam."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tightbeam --version")
  end
end
