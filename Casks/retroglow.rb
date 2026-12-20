cask "retroglow" do
  version "0.1.0"
  sha256 "c8eece11ee6cd3ae442a1ef4355df965e8744d9992f7239731b6e0ba7b0b8ee4"

  url "https://github.com/Kombuchelada/retroglow/releases/download/v#{version}/Retroglow-#{version}.zip"
  name "Retroglow"
  desc "Lighting and DPI control for the Ducky Secret M Retro mouse"
  homepage "https://kombuchelada.github.io/retroglow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Retroglow.app"

  # The login helper, when "Keep this color after replugging or restarting" is on.
  uninstall launchctl: "io.github.kombuchelada.retroglow.helper",
            quit:      "io.github.kombuchelada.retroglow"

  zap trash: [
    "~/Library/Containers/io.github.kombuchelada.retroglow",
    "~/Library/Containers/io.github.kombuchelada.retroglow.helper",
    "~/Library/Group Containers/2TFBMSU6TP.io.github.kombuchelada.retroglow",
  ]
end
