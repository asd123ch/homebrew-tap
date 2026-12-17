cask "rdp123" do
  version "0.7.16"
  sha256 "e941f8c2d367d6b454cebd848eea2f2ace1bd501a88975ebac0329d99c76cf64"

  url "https://github.com/asd123ch/rdp123/releases/download/v#{version}/RDP123-#{version}.dmg"
  name "RDP123"
  desc "Native remote desktop client for Windows PCs"
  homepage "https://github.com/asd123ch/rdp123"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "RDP123.app"

  uninstall quit: "ch.asd123.rdp123"

  zap trash: [
    "~/Library/Application Support/ch.asd123.RDP123",
    "~/Library/Preferences/ch.asd123.rdp123.plist",
    "~/Library/Saved Application State/ch.asd123.rdp123.savedState",
  ]
end
