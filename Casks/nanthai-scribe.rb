cask "nanthai-scribe" do
  version "0.2.0"
  sha256 "df9e10147053106aa699f3d836a521a8e7015f0fdea7e4c995577731b18aa140"

  url "https://github.com/thevarsek/nanthai-scribe-oss/releases/download/v#{version}/NanthAi-Scribe-#{version}.dmg"
  name "NanthAi Scribe"
  desc "On-device dictation, meeting transcription and rewriting"
  homepage "https://scribe.nanthai.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "NanthAi Scribe.app"
  binary "#{appdir}/NanthAi Scribe.app/Contents/MacOS/scribe"

  zap trash: [
    "~/Library/Application Support/NanthAi Scribe",
    "~/Library/Caches/tech.nanthai.Scribe",
    "~/Library/HTTPStorages/tech.nanthai.Scribe",
    "~/Library/Preferences/tech.nanthai.Scribe.plist",
  ]
end
