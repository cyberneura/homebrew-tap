cask "stashling" do
  version "0.10.0"
  sha256 "995544ffa39735baee99f5d695408994f103057abdd336ec2bbc70a210b2dbf7"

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
