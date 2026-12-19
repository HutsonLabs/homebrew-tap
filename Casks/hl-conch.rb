# frozen_string_literal: true

cask "hl-conch" do
  version "261219.1749.221"
  sha256 "d5b71aa7b4cbd6d0d597dbf5e004efc9e29ae5f425b3d39f9847672401c20c01"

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
