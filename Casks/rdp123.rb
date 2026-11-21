cask "rdp123" do
  version "0.7.8"
  sha256 "e9d8dbf7424ef6734a2b14aad649dceeaa42ce42d8b775524f93346bde87ea4d"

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
