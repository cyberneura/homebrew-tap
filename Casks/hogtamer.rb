cask "hogtamer" do
  version "0.16.0"
  sha256 "bb27482ab11ce418d28897d1ece873bcf4530768352149c57922ec7e6e6e4e42"

  url "https://github.com/cyberneura/hogtamer/releases/download/v#{version}/Hogtamer_#{version}_universal.dmg"
  name "Hogtamer"
  desc "Finds runaway CPU processes and disconnected Chrome helpers"
  homepage "https://github.com/cyberneura/hogtamer"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  # Package.swift declares .macOS(.v14), so anything older cannot run it.
  depends_on macos: :sonoma

  app "Hogtamer.app"
  # The cli lives inside the bundle rather than being shipped beside it, so the
  # app and the command cannot end up as different versions of each other.
  binary "#{appdir}/Hogtamer.app/Contents/MacOS/hogtamer"

  # A menu bar app with no windows is not quit by closing anything, so an
  # upgrade would otherwise replace the bundle underneath a running copy.
  uninstall quit: "com.cyberneura.hogtamer"

  # bundle identifier (com.cyberneura.hogtamer) matches packaging/Info.plist.
  #   https://github.com/cyberneura/hogtamer/blob/main/packaging/Info.plist
  # These are the paths a menu bar app gets from AppKit, UserDefaults and
  # UserNotifications. zap skips paths that are not
  # there, so this is drawn wider than what exists today.
  #
  # Not covered: the login item. It is an SMAppService registration held by
  # macOS, not a file, so zap cannot reach it; turn it off in the app before
  # uninstalling, or in System Settings > General > Login Items afterwards.
  zap trash: [
    "~/Library/Caches/com.cyberneura.hogtamer",
    "~/Library/Preferences/com.cyberneura.hogtamer.plist",
    "~/Library/Saved Application State/com.cyberneura.hogtamer.savedState",
  ]
end
