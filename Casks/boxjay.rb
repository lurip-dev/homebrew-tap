cask "boxjay" do
  arch intel: "-intel"

  version "1.0.2974"
  sha256 arm:   "a34518100d0e3f6bd684931aa711804c61a21002131b5b2f3e20e975283497a8",
         intel: "b10bedb2ca51f929bc69e7848fb5ef298d5fa7c8faf3b0bf5367ee45e2784760"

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
