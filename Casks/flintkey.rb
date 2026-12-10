cask "flintkey" do
  version "0.24.0"
  sha256 "b59bc9803e1f83e3206a6ab1bf3c42190ea9bade22ff4d1d98f3df95bb9dff1d"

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
