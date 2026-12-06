cask "fan-control" do
  version "1.1.1"
  sha256 "9b953838189452e1c350c8d23ebef9d1a1b191b4e9d3740afcd6e9337d36b5fa"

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

  # Quitting hands the fans back to macOS. The privileged helper stays installed so
  # upgrades don't ask for an administrator password again; `zap` removes it.
  uninstall quit: "app.fancontrol.FanControl"

  zap launchctl: "app.fancontrol.helper",
      delete:    [
        "/Library/LaunchDaemons/app.fancontrol.helper.plist",
        "/Library/PrivilegedHelperTools/app.fancontrol.helper",
      ],
      trash:     "~/Library/Preferences/app.fancontrol.FanControl.plist"

  caveats <<~EOS
    Fan Control supports Intel Macs only.

    The first time you choose a fan curve, Fan Control asks for an administrator
    password to install the helper that sets fan speeds. To remove the helper
    along with the app, run:
      brew uninstall --zap --cask fan-control
  EOS
end
