# frozen_string_literal: true

cask "hl-conch" do
  version "261222.711.266"
  sha256 "33ef8921c8cd50ccfa45e2069cb492bccfa3247d0482bcd893fc6e6efe2ec3fe"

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
