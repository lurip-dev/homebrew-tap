cask "shellferry" do
  arch intel: "-intel"

  version "1.0.513"
  sha256 arm:   "465af09dd3f20857659baa8bb7866d7249c3a04f62bdbf0b14a25f042d42964e",
         intel: "e9e1aab2fc971ab327bacf5f6b5493a5f75df77d21be03b1788fede1726b73ab"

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
