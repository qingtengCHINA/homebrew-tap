cask "clickagain" do
  version "1.0.2"
  sha256 "8ccd958b2c89d0c1476937f4c0da168ef7c711de15e0fa0ff72c3ab44c303c70"

  url "https://github.com/qingtengCHINA/ClickAgain/releases/download/v#{version}/ClickAgain-#{version}.dmg"
  name "ClickAgain"
  desc "Minimize or hide active apps by clicking their Dock icon again"
  homepage "https://github.com/qingtengCHINA/ClickAgain"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "ClickAgain.app"

  zap trash: [
    "~/Library/Preferences/com.clickagain.app.plist",
    "~/Library/Saved Application State/com.clickagain.app.savedState",
  ]
end
