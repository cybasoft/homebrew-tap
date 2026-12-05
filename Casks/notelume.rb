cask "notelume" do
  version "1.0.5"
  sha256 "4e890e62dea5a755f6bf8854c151f505ac9fcb0d1e72695a6613a4a85be02b60"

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
