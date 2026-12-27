cask "hemodiff" do
  version "0.1.0"
  sha256 "b05a657af9691dc655c5cf139d63a9ea1e7c8302527e5193ccb1f5726b7de01d"

  url "https://github.com/nateships/hemodiff/releases/download/v#{version}/hemodiff.dmg"
  name "hemodiff"
  desc "Compare and merge text, folders, Git changes, images and data files"
  homepage "https://hemodiff.nateships.dev/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "hemodiff.app"
  binary "#{appdir}/hemodiff.app/Contents/Resources/hemodiff"

  zap trash: [
    "~/Library/Application Support/hemodiff",
    "~/Library/Preferences/dev.nateships.hemodiff.plist",
  ]
end
