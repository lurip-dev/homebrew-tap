cask "shellferry" do
  arch intel: "-intel"

  version "1.0.527"
  sha256 arm:   "77036f687910574d50b7e99780d5c30258db00a944f49437eead190e41e80dea",
         intel: "1582f35cf81b25b2c0b24ac5acaf1c1a981ea914dfd3d4d31b518551a1a7527b"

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
