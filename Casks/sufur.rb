cask "sufur" do
  version "1.0.1"
  sha256 "0e6bca83d07be233284d910cab69dc26c9329ae700538e0bdcb3efa3220bd558"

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
