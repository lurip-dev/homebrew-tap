cask "shellferry" do
  arch intel: "-intel"

  version "1.0.545"
  sha256 arm:   "f9c1e1ab14af4f4ff3838eee45204389ed0280d6d59767e8e32b526caf2912e2",
         intel: "38294a29fc38da5ce7d4099bc4eb2026ee2354379f572dd58f397ebc61599c8b"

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
