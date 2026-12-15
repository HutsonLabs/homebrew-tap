# frozen_string_literal: true

cask "hl-bear" do
  version "261215.2109.542"
  sha256 "b76d4745e40f0af758d567ff9d7ded2176bb39389638d507272f31aa50e5f8a2"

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
