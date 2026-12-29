class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8938

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8938/tightbeam-0.1.18-darwin-aarch64-a70db95.tgz"
    sha256 "f4f1bdefa79bc1c202f9a483acfb6f597474e398a69f14641a28dc65dbfac531"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8938/tightbeam-0.1.18-linux-x86_64-a70db95.tgz"
    sha256 "3e1a1826519791137101a2ed002e0a34f8487fe6f78dc15c03c89acb892f6d39"
  end

  def install
    libexec.install Dir["*"]
    # Homebrew changes some packaged files, and an upgraded gateway
    # takes over a database only from files that match their release. Setup
    # unpacks this copy.
    cp cached_download, libexec/"release.tgz"
    bin.install_symlink libexec/"bin/tightbeam"
  end

  def caveats
    home = Pathname(Dir.home)
    if OS.mac?
      system_service = Pathname("/Library/LaunchDaemons/com.tightbeam.gateway.plist")
      user_service = home/"Library/LaunchAgents/com.tightbeam.gateway.plist"
      watcher = home/"Library/LaunchAgents/com.tightbeam.upgrade.plist"
    else
      system_service = Pathname("/etc/systemd/system/tightbeam.service")
      user_service = home/".config/systemd/user/tightbeam.service"
      watcher = home/".config/systemd/user/tightbeam-upgrade.path"
    end

    if system_service.exist?
      "To upgrade your running Tightbeam, run: #{opt_bin}/tightbeam upgrade"
    elsif user_service.exist? && watcher.exist?
      <<~EOS
        Your running Tightbeam upgrades itself in the background within a moment.
        To do it now and see the result, run: #{opt_bin}/tightbeam upgrade
      EOS
    elsif user_service.exist?
      <<~EOS
        To upgrade your running Tightbeam, run: #{opt_bin}/tightbeam upgrade
        After that, it upgrades itself in the background after each brew upgrade.
      EOS
    else
      "Run tightbeam setup to configure Tightbeam."
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tightbeam --version")
  end
end
