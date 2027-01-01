cask "sleepbar" do
  version "1.7.0"
  sha256 "459a7f9dd1ef2d8450126c6445d44c12f46628ca54d97c6c16df9f11c0887f36"

  url "https://github.com/nateships/sleepbar/releases/download/v#{version}/SleepBar.dmg"
  name "SleepBar"
  desc "Sleep timer for the menu bar"
  homepage "https://sleepbar.nateships.dev/"

  livecheck do
    url "https://github.com/nateships/sleepbar/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SleepBar.app"

  uninstall quit: "app.sleepbar.SleepBar"

  zap trash: [
    "~/Library/Caches/app.sleepbar.SleepBar",
    "~/Library/HTTPStorages/app.sleepbar.SleepBar",
    "~/Library/Preferences/app.sleepbar.SleepBar.plist",
  ]
end
