cask "hemodiff" do
  version "0.3.1"
  sha256 "55a65139cd9d20c7e6753c2e65b7b420622c44a8f1638ce724baca16d9ccb0dc"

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
