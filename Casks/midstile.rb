cask "midstile" do
  version "0.2.0"
  sha256 "20e0397b9ac34e5a339dd937a819477ebd91d0113a40ed0f9d2520b89146842d"

  url "https://github.com/cyberneura/midstile/releases/download/v#{version}/Midstile-#{version}.dmg"
  name "Midstile"
  desc "Window halves, tiling and off-screen rescue from the menu bar"
  homepage "https://github.com/cyberneura/midstile"

  livecheck do
    url :url
    strategy :github_latest
  end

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
