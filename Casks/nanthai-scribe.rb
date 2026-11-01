cask "nanthai-scribe" do
  version "0.1.4"
  sha256 "c01df87d47d294f5cd723c4098971c39fbdcea942cf78f87885dbd31f66e1504"

  url "https://github.com/thevarsek/nanthai-scribe-oss/releases/download/v#{version}/NanthAi-Scribe-#{version}.dmg",
      verified: "github.com/thevarsek/nanthai-scribe-oss/"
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

  zap trash: [
    "~/Library/Application Support/NanthAi Scribe",
    "~/Library/Caches/tech.nanthai.Scribe",
    "~/Library/HTTPStorages/tech.nanthai.Scribe",
    "~/Library/Preferences/tech.nanthai.Scribe.plist",
  ]
end
