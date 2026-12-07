class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 7322

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7322/tightbeam-0.1.17-darwin-aarch64-8915915.tgz"
    sha256 "014ea002ff2cab46ef9986dd51b98e21adbea105a86106466001f64b329e9099"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7322/tightbeam-0.1.17-linux-x86_64-8915915.tgz"
    sha256 "f3f721c361d8b56223d005a54e259e11936c6b046dbea7bb9a274272a4ec5680"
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
