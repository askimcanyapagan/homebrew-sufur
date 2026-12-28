cask "sufur" do
  version "1.0.0"
  sha256 "0bcae36ecfddf854df041963fe9864ce7b0a1218a18ff4350dc7d3c584b1a975"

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
