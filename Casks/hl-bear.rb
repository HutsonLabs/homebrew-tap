# frozen_string_literal: true

cask "hl-bear" do
  version "261215.2325.544"
  sha256 "6eacf2e0faea2493fcf1873c12db07ec2fcca8650feb635d80e4012942f61ee2"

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
