cask "lowlight" do
  version "1.0.4"
  sha256 "29856768f7b2ac497cfa8fb0a7d1c821d2a19075963947a077518002ce8d5623"

  url "https://github.com/Isaac-Harper/lowlight/releases/download/v#{version}/Lowlight-#{version}.zip"
  name "Lowlight"
  desc "Dims the keyboard backlight below the system minimum"
  homepage "https://github.com/Isaac-Harper/lowlight"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Lowlight.app"

  uninstall quit: "dev.isaacharper.lowlight"

  zap trash: "~/Library/Preferences/dev.isaacharper.lowlight.plist"
end
