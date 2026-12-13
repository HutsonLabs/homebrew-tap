# frozen_string_literal: true

cask "hl-termhut" do
  version "26.12.13"
  sha256 "b685736b3bf58f816e000052b323c914fe51ae09ccc6e5cbd5d8beee12f817d5"

  url "https://termhut.hutsonlabs.com/releases/download/v#{version}/term.hut_#{version}.dmg"
  name "term.hut"
  desc "Terminal workspace"
  homepage "https://termhut.hutsonlabs.com/"

  livecheck do
    url "https://hutsonlabs.com/termhut/download"
    regex(/\bterm\.hut[._-]v?([0-9]+(?:\.[0-9]+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "term.hut.app"

  zap launchctl: "com.qflow.termhut.web",
      trash:     [
        "~/.hutsonlabs/term.hut",
        "~/.term-hut",
        "~/Library/Application Support/com.hutsonlabs.termhut",
        "~/Library/Application Support/term-hut",
        "~/Library/Caches/com.hutsonlabs.termhut",
        "~/Library/LaunchAgents/com.qflow.termhut.web.plist",
        "~/Library/Logs/term-hut",
        "~/Library/Preferences/com.hutsonlabs.termhut.plist",
        "~/Library/WebKit/com.hutsonlabs.termhut",
      ]
end
