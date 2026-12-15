class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 7967

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7967/tightbeam-0.1.17-darwin-aarch64-0824d6a.tgz"
    sha256 "bcb19295b833ea05bc13c6f493f06a69c32efa59a4c17e1866b74b370d709459"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7967/tightbeam-0.1.17-linux-x86_64-0824d6a.tgz"
    sha256 "154d5f46af828ab60ba88143ce4362af43716a6aae23b247a0d09f5c68c72a6d"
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
