# frozen_string_literal: true

cask "hl-termhut" do
  version "26.12.15"
  sha256 "bb4bbd6c1efb61e4c240bbe1725f668648291b2a2aaac76c3b5c4a1e0048ce9e"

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
