cask "boxjay" do
  arch intel: "-intel"

  version "1.0.2301"
  sha256 arm:   "102f999ad11ad6d9cae387ac23a732eff202b634b975db0ef03d4e4988cab42e",
         intel: "9e6225948d84d2840ecc38676b54bd04150fb658ba9bc37af488e3c598787013"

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
