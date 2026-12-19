class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8114

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8114/tightbeam-0.1.18-darwin-aarch64-0f333b8.tgz"
    sha256 "2f6df549c31cd2834b7e824f4fc175ba5301b762f5a4f3ca825d4b19d7b9504e"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8114/tightbeam-0.1.18-linux-x86_64-0f333b8.tgz"
    sha256 "8222bd0a6368852160c84f9ae51dd5d18d7ae5b2b81cf76fd34b36346983ad2f"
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
