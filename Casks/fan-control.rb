cask "fan-control" do
  version "1.2"
  sha256 "a1033ae6406ab947350c87272e25fbdf9c0a480d0266a55df156ccfca407daeb"

  url "https://github.com/Kombuchelada/fan-control/releases/download/v#{version}/Fan-Control.zip"
  name "Fan Control"
  desc "Menu bar app for choosing fan speed curves"
  homepage "https://github.com/Kombuchelada/fan-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on macos: :sonoma

  app "Fan Control.app"

  # Quitting hands the fans back to macOS. The helper lives inside the app and stops when
  # the app is replaced or deleted.
  uninstall quit: "app.fancontrol.FanControl"

  # The launchd job and /Library files are the helper Fan Control 1.1.1 and earlier installed.
  zap launchctl: "app.fancontrol.helper",
      delete:    [
        "/Library/LaunchDaemons/app.fancontrol.helper.plist",
        "/Library/PrivilegedHelperTools/app.fancontrol.helper",
      ],
      trash:     "~/Library/Preferences/app.fancontrol.FanControl.plist"

  caveats <<~EOS
    Fan Control supports Intel Macs only.

    The first time you choose a fan curve, Fan Control asks you to allow its
    helper, which sets fan speeds, in System Settings > General >
    Login Items & Extensions > Allow in the Background.

    Upgrading from 1.1.1 or earlier, Fan Control asks for an administrator
    password once to remove the old helper from /Library.
  EOS
end
