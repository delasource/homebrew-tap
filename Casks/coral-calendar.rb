cask "coral-calendar" do
  version "0.1.0"
  sha256 "e5c9bbfc0c4a5b16265e13d05a9bd5fe25a41b65946d5ff5878e7796d4707a40"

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
