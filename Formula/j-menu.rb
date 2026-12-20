class JMenu < Formula
  desc "Simple TUI menu launcher. Press `j` and Enter to pick and run a command"
  homepage "https://github.com/cyberneura/j-menu"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cyberneura/j-menu/releases/download/v0.5.1/j-menu-aarch64-apple-darwin.tar.xz"
      sha256 "362f187a13855b25978a8a5876c8047c5eb9fe1e215c493e1feb2137601187bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cyberneura/j-menu/releases/download/v0.5.1/j-menu-x86_64-apple-darwin.tar.xz"
      sha256 "125f8ca7c1bd4b9fbec2b51c7abb11947b859e984dbc3abfd2f6a83f21fec7bf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cyberneura/j-menu/releases/download/v0.5.1/j-menu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "245e7cb9ff1072bf46e43ce1d1f2bf412140c4d4b9acf605bc9afa6111cdd8f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cyberneura/j-menu/releases/download/v0.5.1/j-menu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ba86bb93596f9dd3d0a370d264ee129e93951d63c0b4287d4610ef070d5c437"
    end
  end
  license "MIT"

  # The urls spell the version out, as cargo-dist builds them and as
  # Formula/taskshoot.rb does. scripts/update.py moves them on with the version.
  livecheck do
    url :url
    strategy :github_latest
  end

  def install
    bin.install "j-menu"
  end

  test do
    assert_match "j-menu", shell_output("#{bin}/j-menu --version")
  end
end
