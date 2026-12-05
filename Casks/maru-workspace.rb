cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.38"
  sha256 arm:   "44ef3aa194758c94d4f69101fec16f3be790515246805edec4444efd480bf88d",
         intel: "352d1ab67d1099d635555af033570a815f436be934545a8f361f53ec1a8045e4"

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
