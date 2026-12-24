# frozen_string_literal: true

cask "hl-conch" do
  version "261224.1550.312"
  sha256 "3727612be5a877aaa9957b0082ce38dfe3928ad8eb6ecb2d5551c4ce61963d53"

  url "https://hutsonlabs.com/conch/releases/download/v#{version}/Conch_#{version}.dmg"
  name "Conch"
  desc "Terminal workspace"
  homepage "https://hutsonlabs.com/conch/"

  livecheck do
    url "https://hutsonlabs.com/conch/download"
    regex(/\bConch[._-]v?([0-9]+(?:\.[0-9]+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Conch.app"

  zap launchctl: [
        "com.hutsonlabs.conch.web",
        "com.qflow.termhut.web",
      ],
      trash:     [
        "~/.conch",
        "~/.config/conch",
        "~/.hutsonlabs/conch",
        "~/.hutsonlabs/term.hut",
        "~/.term-hut",
        "~/Library/Application Support/com.hutsonlabs.termhut",
        "~/Library/Application Support/term-hut",
        "~/Library/Caches/com.hutsonlabs.termhut",
        "~/Library/LaunchAgents/com.hutsonlabs.conch.web.plist",
        "~/Library/LaunchAgents/com.qflow.termhut.web.plist",
        "~/Library/Logs/Conch",
        "~/Library/Logs/term-hut",
        "~/Library/Preferences/com.hutsonlabs.termhut.plist",
        "~/Library/WebKit/com.hutsonlabs.termhut",
      ]
end
