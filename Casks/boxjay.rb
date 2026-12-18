cask "boxjay" do
  arch intel: "-intel"

  version "1.0.2364"
  sha256 arm:   "0c3f87787457d75ba48da45bce1d8f597907db9cb4fd568d56d37bbbb19cf35b",
         intel: "e786770c6556bb9049af3adb0f1ac687bf1e5fec3593e9c059f546cc08179098"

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
