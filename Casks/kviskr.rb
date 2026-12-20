cask "kviskr" do
  version "0.8.0"
  sha256 "4c0906b5a8446e60397804504e6f46e8b97682ac8cddd81dccae81da8e84a537"

  url "https://github.com/andyarntsen-alt/kviskr-downloads/releases/download/v#{version}/Kviskr.dmg"
  name "Kviskr"
  desc "Norsk diktering og tale til tekst med lokal NB-Whisper"
  homepage "https://kviskr.no"

  livecheck do
    url "https://kviskr.no/api/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kviskr.app"

  zap trash: [
    "~/Library/Application Support/com.kviskr.app",
    "~/Library/Preferences/com.kviskr.app.plist",
  ]
end
