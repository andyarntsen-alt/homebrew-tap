cask "kviskr" do
  version "0.8.1"
  sha256 "9324e6489e2e11c74ae0d1fdbb9bdf84b430b8ac2f1a56b105059671727abf6d"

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
