cask "hemodiff" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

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
