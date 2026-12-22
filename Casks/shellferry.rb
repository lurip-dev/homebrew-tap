cask "shellferry" do
  arch intel: "-intel"

  version "1.0.567"
  sha256 arm:   "da127e091705e8fb14e42d95d6bbba6d27354de5538bc489748806917ed6f9ff",
         intel: "dbb2971addfe3a115bbbd4d1ba32270256b526dff7e0912655731d2c19cac870"

  url "https://github.com/lurip-dev/shellferry-releases/releases/download/v#{version}/Shellferry-#{version}#{arch}.dmg",
      verified: "github.com/lurip-dev/shellferry-releases/"
  name "Shellferry"
  desc "SFTP, FTP, WebDAV and S3 file manager with an SSH terminal"
  homepage "https://shellferry.lurip.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Shellferry.app"
  binary "#{appdir}/Shellferry.app/Contents/MacOS/sferry"

  uninstall quit: "dev.lurip.shellferry"

  zap trash: "~/Library/Application Support/Shellferry"
end
