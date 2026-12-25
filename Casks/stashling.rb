cask "stashling" do
  version "0.14.0"
  sha256 "86088f4a70f7c53cf3e5810554c13e9dab7a467e444f85306eb916e5b39cfabc"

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
