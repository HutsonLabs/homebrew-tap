# frozen_string_literal: true

cask "hl-bear" do
  version "26.12.522.d880bce"
  sha256 "757a57bbfca45d51242fb13bdcb794ecc00e49df4964bf6a314eb0a5e9d07150"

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
