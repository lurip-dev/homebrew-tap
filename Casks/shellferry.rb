cask "shellferry" do
  arch intel: "-intel"

  version "1.0.531"
  sha256 arm:   "e84f196ef7a6946e1e6b559d0431d8679cf0199d852942465604865d57b4d97f",
         intel: "a7c69271a79fa5a0a137dce981de15fbf03c27fa122ce87860c14b5d05732c75"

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
