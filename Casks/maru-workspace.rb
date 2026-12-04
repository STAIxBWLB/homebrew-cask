cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.34"
  sha256 arm:   "6835d197266395afc6be29d367927c9d54513f38ab517867d2734eeeac5bd269",
         intel: "5663a2f1d5df256b710ea344567b980402d9fecab0049e3fa76176f44ec63153"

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
