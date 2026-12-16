class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 7996

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B7996/tightbeam-0.1.18-darwin-aarch64-b93087f.tgz"
    sha256 "34f3926c8db5437c4a495eb364c722d230b3400d97d8405d31b78a11bb5370af"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B7996/tightbeam-0.1.18-linux-x86_64-b93087f.tgz"
    sha256 "14e941a56dd1bace3949a92e137d6b008ec348755b383c371c1e67eb20609e80"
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
