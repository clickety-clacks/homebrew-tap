class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8573

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8573/tightbeam-0.1.18-darwin-aarch64-296faf3.tgz"
    sha256 "e0175fbb9283c0d0fa6d2de43edbdb4f9e1a484c319a4880ba80ab5195a0fa97"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8573/tightbeam-0.1.18-linux-x86_64-296faf3.tgz"
    sha256 "44924d8572234b77ce66e573ca7df304401dc8f1404cc3a8c67dc6a6473c8884"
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
