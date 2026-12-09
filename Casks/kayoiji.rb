cask "kayoiji" do
  version "0.17.0"
  sha256 "a7f65c90182be8bb5f5d8889dc417a8c1d1e83ba94e48d06f51dd0f2d2b8cb43"

  url "https://github.com/cyberneura/kayoiji/releases/download/v#{version}/Kayoiji_#{version}_aarch64.zip"
  name "Kayoiji"
  desc "Japanese input method that types Japanese and English without switching modes"
  homepage "https://github.com/cyberneura/kayoiji"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The English check runs on Apple's on-device language model, which only exists on Apple
  # silicon, so the release is built for arm64 alone.
  depends_on arch: :arm64

  # macOS keeps an input method usable while another app holds Secure Event Input only when it is
  # installed in /Library/Input Methods. One in ~/Library/Input Methods is taken off the focused
  # field, and keys stop reaching it even after "kana" selects it again.
  input_method "Kayoiji.app", target: "/Library/Input Methods/Kayoiji.app"

  # The bundle identifier is the `identifier` in src-tauri/tauri.conf.json; Tauri keeps learned
  # conversions (learning.json) and settings (settings.toml, rules.toml) under it.
  zap trash: [
    "~/Library/Application Support/com.cyberneura.inputmethod.Kayoiji",
    "~/Library/Caches/com.cyberneura.inputmethod.Kayoiji",
    "~/Library/Caches/kayoiji",
    "~/Library/WebKit/com.cyberneura.inputmethod.Kayoiji",
    "~/Library/WebKit/kayoiji",
  ]

  caveats <<~EOS
    Kayoiji is installed in /Library/Input Methods, which needs an administrator password.

    Add Kayoiji as an input source before typing with it:
      System Settings > Keyboard > Input Sources > Edit > + > Japanese > Kayoiji
    If Kayoiji is not in the list, log out and log back in.

    After an upgrade, the previous version can keep running until you log out and log back in.
  EOS
end
