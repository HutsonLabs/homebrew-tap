# frozen_string_literal: true

cask "hl-bear" do
  version "26.12.519.c2aa7da"
  sha256 "50e81e8e6971ba18f0dbec311e8fe20aae7ed1e348526747bc6e84763038c731"

  url "https://bear.hutsonlabs.com/download/bear-#{version}/Bear-#{version}.dmg"
  name "Bear"
  desc "HutsonLabs web browser"
  homepage "https://bear.hutsonlabs.com/"

  livecheck do
    url "https://hutsonlabs.com/bear/download"
    regex(/\bBear[._-]v?([0-9]+(?:\.[0-9]+)+\.[0-9a-f]+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Bear.app"

  zap trash: [
    "~/Library/Application Support/Bear",
    "~/Library/Caches/com.hutsonlabs.bear",
    "~/Library/HTTPStorages/com.hutsonlabs.bear",
    "~/Library/HTTPStorages/com.hutsonlabs.bear.binarycookies",
    "~/Library/Preferences/com.hutsonlabs.bear.plist",
    "~/Library/WebKit/com.hutsonlabs.bear",
  ]
end
