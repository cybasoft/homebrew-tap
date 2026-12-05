cask "notelume" do
  version "1.0.4"
  sha256 "3e2d5b5e8f5175e836d799805d2bc8eef3f45b2f4257856d280951486767e628"

  url "https://github.com/cybasoft/notelume/releases/download/v#{version}/NoteLume-#{version}.dmg"
  name "NoteLume"
  desc "Markdown notes for your Mac with MenuBar integration"
  homepage "https://github.com/cybasoft/notelume"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "NoteLume.app"

  zap trash: [
    "~/Library/Containers/com.cybasoft.notelume",
    "~/Library/Preferences/com.cybasoft.notelume.plist",
  ]
end
