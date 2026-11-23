cask "coral-calendar" do
  version "0.1.1"
  sha256 "508a0e73d0399366decb50ab1605c9d53515a6a2e6378ea12c9fc6797585c771"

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
