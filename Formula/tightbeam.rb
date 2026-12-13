class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 7873

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7873/tightbeam-0.1.17-darwin-aarch64-0b1cf73.tgz"
    sha256 "5e2ef3b221729e161a5fb3be96e199cad63d5840b94c525e4b8ff6372710e31d"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7873/tightbeam-0.1.17-linux-x86_64-0b1cf73.tgz"
    sha256 "a9f98b60226fb969747e82cddb596700b450663c4fca8223b9e751950ca735e7"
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
