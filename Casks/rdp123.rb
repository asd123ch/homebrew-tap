cask "rdp123" do
  version "0.7.9"
  sha256 "d107841147b6b918e2d132d1bd9e87837b1bd8025249ee332442c3a24d048742"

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
