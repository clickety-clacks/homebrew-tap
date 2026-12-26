class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8571

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8571/tightbeam-0.1.18-darwin-aarch64-deed8e9.tgz"
    sha256 "321e464714e0416e911355495feb2ee9554ab8a857a87dc3d4169a9667d1312f"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8571/tightbeam-0.1.18-linux-x86_64-deed8e9.tgz"
    sha256 "04330a0a806d2a9514f39bd43b4e62bec5b651284dae807697af35e81de1b291"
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
