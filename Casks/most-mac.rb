cask "most-mac" do
  version "1.0.0,16"
  sha256 "bb4d427c0f68655313531dc666951263ee375469d29d8915639b239a0828d658"

  url "https://most-app-downloads.s3.eu-central-1.amazonaws.com/mac/Most-Mac-#{version.csv.first}-#{version.csv.second}.dmg",
      verified: "most-app-downloads.s3.eu-central-1.amazonaws.com/mac/"
  name "Most Mac"
  desc "SSH and mosh terminal with tmux sessions and a local shell"
  homepage "https://mostterminal.com/"

  livecheck do
    url "https://most-app-downloads.s3.eu-central-1.amazonaws.com/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Most Mac.app"

  # Not group.most's Group Container or the keychain: the App Store's iPad
  # app, when installed beside Most Mac, shares them.
  zap trash: [
    "~/Library/Application Support/TheBridge",
    "~/Library/Caches/app.thebridge.TheBridge.mac",
    "~/Library/HTTPStorages/app.thebridge.TheBridge.mac",
    "~/Library/Preferences/app.thebridge.TheBridge.mac.plist",
    "~/Library/Saved Application State/app.thebridge.TheBridge.mac.savedState",
  ]
end
