cask "stashling" do
  version "0.10.3"
  sha256 "38de5d6a1d9a15146f8867ee12450dade176bc29727be1f03bee78644336376b"

  url "https://github.com/cyberneura/stashling/releases/download/v#{version}/Stashling_#{version}_universal.dmg"
  name "Stashling"
  desc "Clipboard history in the menu bar"
  homepage "https://github.com/cyberneura/stashling"

  livecheck do
    url :url
    strategy :github_latest
  end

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
