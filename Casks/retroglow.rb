cask "retroglow" do
  version "0.1.1"
  sha256 "39413e00041c5a09a7ee926cd71d9a141e14606663a0f1068017d56a4bedb750"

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
