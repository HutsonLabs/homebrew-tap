# frozen_string_literal: true

cask "hl-editor" do
  version "26.11.4"
  sha256 "85ab305f825c76d1ce7275063dd6a39a30905dcebe3d54d7f72fa27bf6ae178e"

  url "https://editor.hutsonlabs.com/download/v#{version}/Editor_#{version}_aarch64.dmg"
  name "Editor"
  desc "Text and code editor"
  homepage "https://editor.hutsonlabs.com/"

  livecheck do
    url "https://editor.hutsonlabs.com/download"
    regex(%r{/Editor[._-]v?([0-9]+(?:\.[0-9]+)+)[._-]aarch64\.dmg}i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Editor.app"

  zap trash: [
    "~/Library/Application Support/com.hutsonlabs.editor",
    "~/Library/Caches/com.hutsonlabs.editor",
    "~/Library/Preferences/com.hutsonlabs.editor.plist",
    "~/Library/WebKit/com.hutsonlabs.editor",
  ]
end
