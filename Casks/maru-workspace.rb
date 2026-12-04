cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.35"
  sha256 arm:   "fef55f88a341340118ec9abbe6db92dd2fe86433cd9be1567cf0c4eeff123c9d",
         intel: "ba6155caf1cfd5f9693bdbf8ccd08860b3aaa3d9d77cd2524db25955b97fcf9f"

  url "https://github.com/STAIxBWLB/maru/releases/download/v#{version}/Maru_#{version}_darwin_#{arch}_dmg.dmg"
  name "Maru"
  desc "Local-first AI workspace desktop app"
  homepage "https://github.com/STAIxBWLB/maru"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Maru.app"

  zap trash: [
    "~/Library/Application Support/kr.maru.desktop",
    "~/Library/Caches/kr.maru.desktop",
    "~/Library/Preferences/kr.maru.desktop.plist",
  ]
end
