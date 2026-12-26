cask "midstile" do
  version "0.11.0"
  sha256 "56137ed867a533158d93e4ec761a3d4d8b764268d8e0dff496a56c8619b06414"

  url "https://github.com/cyberneura/midstile/releases/download/v#{version}/Midstile-#{version}.dmg"
  name "Midstile"
  desc "Window halves, tiling and off-screen rescue from the menu bar"
  homepage "https://github.com/cyberneura/midstile"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  # Package.swift declares .macOS(.v14), so anything older cannot run it.
  depends_on macos: :sonoma

  app "Midstile.app"

  # A menu bar app with no windows is not quit by closing anything, so an
  # upgrade would otherwise replace the bundle underneath a running copy.
  uninstall quit: "com.cyberneura.midstile"

  # bundle identifier (com.cyberneura.midstile) matches packaging/Info.plist.
  #   https://github.com/cyberneura/midstile/blob/main/packaging/Info.plist
  # Midstile stores no settings of its own yet; these are the paths AppKit
  # gives an app. zap skips paths that are not there.
  #
  # Not covered: the Accessibility permission. It is a TCC record held by
  # macOS, not a file, so zap cannot reach it; remove Midstile in System
  # Settings > Privacy & Security > Accessibility afterwards.
  zap trash: [
    "~/Library/Caches/com.cyberneura.midstile",
    "~/Library/Preferences/com.cyberneura.midstile.plist",
    "~/Library/Saved Application State/com.cyberneura.midstile.savedState",
  ]
end
