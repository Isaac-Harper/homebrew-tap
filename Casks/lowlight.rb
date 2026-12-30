cask "lowlight" do
  version "1.0.3"
  sha256 "d0abd1f510e55bd3b02ed37941578c3351d50e5133475a239850e309ade39d75"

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
