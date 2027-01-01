# frozen_string_literal: true

cask "hl-editor" do
  version "270101.2018.1"
  sha256 "6d48fa980d9038665a5f065629a8971e2b2e429f6517e7ca1580d45e1bb04685"

  url "https://hutsonlabs.com/editor/download/#{version}/Editor_#{version}_aarch64.dmg"
  name "Editor"
  desc "Text and code editor"
  homepage "https://hutsonlabs.com/editor/"

  livecheck do
    url "https://hutsonlabs.com/editor/download"
    regex(/\bEditor[._-]v?([0-9]+(?:\.[0-9]+)+)[._-]aarch64\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Editor.app"

  zap trash: [
    "~/Library/Application Support/com.hutsonlabs.editor",
    "~/Library/Caches/com.hutsonlabs.editor",
    "~/Library/Preferences/com.hutsonlabs.editor.plist",
    "~/Library/WebKit/com.hutsonlabs.editor",
  ]
end
