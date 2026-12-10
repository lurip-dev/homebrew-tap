cask "boxjay" do
  arch intel: "-intel"

  version "1.0.2246"
  sha256 arm:   "0be03b3c1711da3997e8150bffc85ef536967c8e10000714b7a6f4a509373504",
         intel: "8f1a2234f411943eb419c55475f2c5d26b159ef4dc602c7063756870afbfa0c1"

  url "https://github.com/lurip-dev/boxjay-releases/releases/download/v#{version}/Boxjay-#{version}#{arch}.dmg",
      verified: "github.com/lurip-dev/boxjay-releases/"
  name "Boxjay"
  desc "Email client with a unified inbox, calendar, tasks and boards"
  homepage "https://boxjay.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Boxjay.app"

  uninstall launchctl: [
              "dev.lurip.boxjay",
              "dev.lurip.boxjay.updatecheck",
            ],
            quit:      "dev.lurip.boxjay"

  zap trash: [
    "~/Library/Application Support/Boxjay",
    "~/Library/Application Support/Boxjay-profiles",
    "~/Library/Preferences/dev.lurip.boxjay.plist",
  ]
end
