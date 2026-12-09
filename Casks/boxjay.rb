cask "boxjay" do
  arch intel: "-intel"

  version "1.0.2235"
  sha256 arm:   "bdd8d1555e5ca6845c182e6052f028815c5038d52f331c9bd743fc46ac6722eb",
         intel: "a7a8e57e5608dfcbc858ae55c27925fb095a00df9e6c15bd01e56de62cd9e205"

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
