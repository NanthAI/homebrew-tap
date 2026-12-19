cask "nanthai-scribe" do
  version "0.2.2"
  sha256 "d4c88627b810a782b82ea862ff15a25a06b6ddd4b0f4e8607cae331dca8f19a2"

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
