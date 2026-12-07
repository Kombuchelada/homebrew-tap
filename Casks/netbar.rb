cask "netbar" do
  version "1.0.2"
  sha256 "c94f4707a36970bf3e15e584680d0f2c8a9fedb7e3c13ba53fe1deb7d483a6dc"

  url "https://github.com/Kombuchelada/netbar/releases/download/v#{version}/Netbar-#{version}.zip"
  name "Netbar"
  desc "Menu bar icon showing whether Ethernet or Wi-Fi is in use"
  homepage "https://github.com/Kombuchelada/netbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Netbar.app"

  uninstall quit: "io.github.kombuchelada.netbar"

  zap trash: "~/Library/Preferences/io.github.kombuchelada.netbar.plist"
end
