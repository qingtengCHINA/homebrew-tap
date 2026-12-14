cask "clickagain" do
  version "1.1.0"
  sha256 "ba31af71d18631e6b13e0fa4b197cd9bc7334df781b053e556cafb1d6bb61ba3"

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
