class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 7393

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7393/tightbeam-0.1.17-darwin-aarch64-979e9d4.tgz"
    sha256 "13a496e2da138dcb953d1cc64120b7ad9ee255024fb59c6dc0da5b2770de385f"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7393/tightbeam-0.1.17-linux-x86_64-979e9d4.tgz"
    sha256 "4d2c7cd143a7a045f814d041e7b6cbed444a5cea69f923e765afd28dae852b56"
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
