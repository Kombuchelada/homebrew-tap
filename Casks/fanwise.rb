cask "fanwise" do
  version "1.3.1"
  sha256 "edbf5e18dd8e1f95df4a168de2f06cc375e18b477247dce4cdae76b1426d86c4"

  url "https://github.com/Kombuchelada/fanwise/releases/download/v#{version}/Fanwise.zip"
  name "Fanwise"
  desc "Menu bar app for choosing fan speed curves"
  homepage "https://kombuchelada.github.io/fanwise/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :x86_64
  depends_on macos: :sonoma

  app "Fanwise.app"

  # Quitting hands the fans back to macOS. The helper lives inside the app and stops when
  # the app is replaced or deleted.
  uninstall quit: "io.github.kombuchelada.fanwise"

  # The launchd job and /Library files are the helper Fan Control 1.1.1 and earlier installed.
  zap launchctl: "app.fancontrol.helper",
      delete:    [
        "/Library/LaunchDaemons/app.fancontrol.helper.plist",
        "/Library/PrivilegedHelperTools/app.fancontrol.helper",
      ],
      trash:     [
        "~/Library/Preferences/app.fancontrol.FanControl.plist",
        "~/Library/Preferences/io.github.kombuchelada.fanwise.plist",
      ]

  caveats <<~EOS
    Fanwise (formerly Fan Control) supports Intel Macs only.

    The first time you choose a fan curve, Fanwise asks you to allow its
    helper, which sets fan speeds, in System Settings > General >
    Login Items & Extensions > Allow in the Background.

    Moving over from Fan Control, Fanwise brings your settings over and asks
    to move Fan Control to the Trash, so two helpers never drive the fans.
  EOS
end
