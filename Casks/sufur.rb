cask "sufur" do
  version "1.0.2"
  sha256 "de5998daae664aeeb80ddca4a6db0893974f31f12549367b490fdb94ae096f0f"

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
