cask "nanthai-scribe" do
  version "0.2.5"
  sha256 "2314b38a9e8c86ea75687f1f9421058d86750c457bcce739a7b12329c4443f09"

  url "https://github.com/NanthAI/scribe-releases/releases/download/v#{version}/NanthAi-Scribe-#{version}.dmg"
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
