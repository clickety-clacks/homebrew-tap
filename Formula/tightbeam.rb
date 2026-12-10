class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.17"
  revision 7618

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7618/tightbeam-0.1.17-darwin-aarch64-2bacb5c.tgz"
    sha256 "e3837e6cc3739bd0f27b6324a9ce5210a55acc63d21e7d32d50b15b8e02e8a96"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.17%2B7618/tightbeam-0.1.17-linux-x86_64-2bacb5c.tgz"
    sha256 "c7bd31a62d2152a0e595b00d5299c5b7ce20b7b70a1e8bf76582befd71e831db"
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
