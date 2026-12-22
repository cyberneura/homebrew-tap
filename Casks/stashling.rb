cask "stashling" do
  version "0.12.0"
  sha256 "9b5fe4a7f4a803a8280f698ee12a315e35eaa091202823f200900d529405ce80"

  url "https://github.com/cyberneura/stashling/releases/download/v#{version}/Stashling_#{version}_universal.dmg"
  name "Stashling"
  desc "Clipboard history in the menu bar"
  homepage "https://github.com/cyberneura/stashling"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on :macos

  app "Stashling.app"

  # ~/.config/stashling is left alone: it holds the user's own settings.
  zap trash: [
    "~/Library/Application Support/com.cyberneura.stashling",
    "~/Library/Caches/com.cyberneura.stashling",
    "~/Library/Preferences/com.cyberneura.stashling.plist",
    "~/Library/Saved Application State/com.cyberneura.stashling.savedState",
    "~/Library/WebKit/com.cyberneura.stashling",
  ]
end
