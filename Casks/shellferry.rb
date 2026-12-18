cask "shellferry" do
  arch intel: "-intel"

  version "1.0.444"
  sha256 arm:   "0dd03138e6b295b7c5878badf9a8a9161ba86755a49668e956390121e198bf7e",
         intel: "c2cabcc30871dd2b174267eadcb3317601731db6b863deb6d0a9adce89d5f8b7"

  url "https://github.com/lurip-dev/shellferry-releases/releases/download/v#{version}/Shellferry-#{version}#{arch}.dmg",
      verified: "github.com/lurip-dev/shellferry-releases/"
  name "Shellferry"
  desc "SFTP and SCP file manager with an SSH terminal"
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
