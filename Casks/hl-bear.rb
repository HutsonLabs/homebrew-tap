# frozen_string_literal: true

cask "hl-bear" do
  version "26.12.527.7b76ec9"
  sha256 "ea1854b8a557c9a933eb04396aab90222b1ebb6049555100a30eab7a6a5c73f9"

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
