cask "glowbar" do
  version "1.1.6"
  sha256 "cf2061e71ff17dc785298252454ff09aff7bc2e703be7c14e5490f7bdd48e4c8"

  url "https://github.com/Kombuchelada/glowbar/releases/download/v#{version}/Glowbar-#{version}.zip"
  name "Glowbar"
  desc "Menu bar app for the RGB lighting on GIGABYTE AORUS monitors"
  homepage "https://github.com/Kombuchelada/glowbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Glowbar.app"
  binary "#{appdir}/Glowbar.app/Contents/Resources/glowbar"

  zap trash: "~/Library/Preferences/io.github.kombuchelada.glowbar.plist"

  caveats <<~EOS
    Connect the monitor's USB upstream cable (USB-C or USB-B) to this Mac.
  EOS
end
