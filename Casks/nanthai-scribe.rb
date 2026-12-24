cask "nanthai-scribe" do
  version "0.2.7"
  sha256 "ff3908b0ebb2a3ab298deaaaa02601ae2fd33b7db99d2c780c908c2f6b133a91"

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
