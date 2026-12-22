cask "shellferry" do
  arch intel: "-intel"

  version "1.0.551"
  sha256 arm:   "4ea5be66cdb1d7ddc67a9506f25fc14e674be22c200c5002ffa40746ac1bb5ce",
         intel: "b2a4d73cd06b8bd9d00ac8c1a0186af4260840b2f0a2215f6b230d8ec335593f"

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
