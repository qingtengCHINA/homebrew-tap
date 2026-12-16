cask "clickagain" do
  version "1.1.1"
  sha256 "86aaeda8a3c102fb515c1148028841295111b55e062ff173f7b29cddf5ecba5e"

  url "https://github.com/qingtengCHINA/ClickAgain/releases/download/v#{version}/ClickAgain-#{version}.dmg"
  name "ClickAgain"
  desc "Minimize or hide active apps by clicking their Dock icon again"
  homepage "https://github.com/qingtengCHINA/ClickAgain"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ClickAgain.app"

  zap trash: [
    "~/Library/Preferences/com.clickagain.app.plist",
    "~/Library/Saved Application State/com.clickagain.app.savedState",
  ]
end
