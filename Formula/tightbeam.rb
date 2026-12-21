class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8281

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8281/tightbeam-0.1.18-darwin-aarch64-fd28aae.tgz"
    sha256 "81f1f3d7b9e748cd7c3fd5a18c2cf5e3c53fe0c0d39ca95ec749a8c8139a1606"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8281/tightbeam-0.1.18-linux-x86_64-fd28aae.tgz"
    sha256 "2debf81408c4052e1225c910c73038cb285a2db544e9a3df2874f78a24eaf4e4"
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
