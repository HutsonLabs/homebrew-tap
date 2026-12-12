# frozen_string_literal: true

cask "hl-bear" do
  version "26.12.430.b99ec8f"
  sha256 "76cba7c8729630e385a4273d41a5415b2712cb149727ea7938ae3973b179e044"

  url "https://bear.hutsonlabs.com/download/bear-#{version}/Bear-#{version}.dmg"
  name "Bear"
  desc "HutsonLabs web browser"
  homepage "https://bear.hutsonlabs.com/"

  livecheck do
    url "https://bear.hutsonlabs.com/download"
    regex(%r{/Bear[._-]v?([0-9]+(?:\.[0-9]+)+\.[0-9a-f]+)\.dmg}i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :golden_gate"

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
