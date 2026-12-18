cask "flintkey" do
  version "0.25.4"
  sha256 "8fd30ae6355c7a90d55e4fc3af58d715ec92e872f63716724c06e46464bd6d4c"

  url "https://github.com/cyberneura/flintkey/releases/download/v#{version}/Flintkey_#{version}_universal.dmg"
  name "Flintkey"
  desc "Keyboard launcher whose settings live in files"
  homepage "https://github.com/cyberneura/flintkey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Flintkey.app"

  # ~/.config/flintkey is left alone: it holds the user's own settings, often a Git checkout.
  zap trash: [
    "~/.local/state/flintkey",
    "~/Library/Caches/com.cyberneura.flintkey",
    "~/Library/Preferences/com.cyberneura.flintkey.plist",
    "~/Library/Saved Application State/com.cyberneura.flintkey.savedState",
    "~/Library/WebKit/com.cyberneura.flintkey",
  ]
end
