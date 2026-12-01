class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 5741

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B5741/tightbeam-0.1.17-darwin-aarch64-21858b9.tgz"
    sha256 "f67973f4fc0741414312d7a139e7e08c00ed7e9a1cc5742bda583aa9967932f9"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B5741/tightbeam-0.1.17-linux-x86_64-21858b9.tgz"
    sha256 "2b343e6f968ce489add4312b2746dc6917c36cad040995761ae8e350482f14d4"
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
