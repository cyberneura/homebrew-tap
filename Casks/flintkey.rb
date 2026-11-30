cask "flintkey" do
  version "0.13.0"
  sha256 "ce159fa549a4e2483c0599198aab54918a3ad1d2100ee4d4860ed9eab1efc8d2"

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
