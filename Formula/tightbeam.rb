class Tightbeam < Formula
  desc "Run and coordinate AI agents"
  homepage "https://github.com/clickety-clacks/tightbeam"
  version "0.1.18"
  revision 8865

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?
  depends_on "node"

  on_macos do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8865/tightbeam-0.1.18-darwin-aarch64-40e09c5.tgz"
    sha256 "c1c092cafbd5fb0bf2de0c9d7f9f5da6598a01de7865dae75ecfecf607bbf59b"
  end

  on_linux do
    url "https://github.com/clickety-clacks/tightbeam/releases/download/v0.1.18%2B8865/tightbeam-0.1.18-linux-x86_64-40e09c5.tgz"
    sha256 "79e31141edad6b8edacba92dd1add4a401b28b72b40effb50e1c4a426d294dc8"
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
