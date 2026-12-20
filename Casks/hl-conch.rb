# frozen_string_literal: true

cask "hl-conch" do
  version "261220.2222.249"
  sha256 "e75023e0ffed14a213983a9e532d416577e8a5295e4eb84b4017dfae7abe4e54"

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
