cask "coral-calendar" do
  version "0.2.1"
  sha256 "30f4ef1e0e9679e02e314912bc9bf0039942e43acf38f3a4d6aaae443733ae27"

  url "https://github.com/delasource/homebrew-tap/releases/download/coral-calendar-#{version}/CoralCalendar-#{version}.dmg"
  name "Coral Calendar"
  desc "Week-focused calendar with Google and Microsoft 365 accounts"
  homepage "https://github.com/delasource/homebrew-tap"

  livecheck do
    url :url
    regex(/^coral-calendar[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # Updates itself (Sparkle, appcast.xml in this repository); `brew upgrade --greedy` still works.
  auto_updates true
  depends_on macos: :sequoia

  app "Coral Calendar.app"

  zap trash: [
    "~/Library/Application Support/CalApp",
    "~/Library/Caches/de.codetuning.CoralCalendar",
    "~/Library/HTTPStorages/de.codetuning.CoralCalendar",
    "~/Library/Preferences/de.codetuning.CoralCalendar.plist",
    "~/Library/Saved Application State/de.codetuning.CoralCalendar.savedState",
  ]
end
