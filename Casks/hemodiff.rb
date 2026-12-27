cask "hemodiff" do
  version "0.2.0"
  sha256 "5d707cb3b7f54b5431bc928cd960f4931abb11bcfedfd4aad3150d1d77e905d2"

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
