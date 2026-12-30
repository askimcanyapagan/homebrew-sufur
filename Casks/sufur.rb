cask "sufur" do
  version "1.1.1"
  sha256 "6de0b842e1abfebf9f0cf23c23b20462f5cc034e53ad99ac8f85cc1569be0f14"

  url "https://github.com/askimcanyapagan/sufur/releases/download/v#{version}/Sufur-#{version}.dmg"
  name "Sufur"
  desc "Make bootable Windows, Linux and VMware ESXi USB drives"
  homepage "https://github.com/askimcanyapagan/sufur"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Sufur.app"

  zap trash: "~/Library/Preferences/io.github.sufur.Sufur.plist"

  caveats <<~EOS
    Sufur is not signed with a paid Apple developer certificate. If macOS blocks it
    the first time, open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
