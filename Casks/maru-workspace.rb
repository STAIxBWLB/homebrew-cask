cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.37"
  sha256 arm:   "df482a798a169808d195c18d129e85906bcefe0758f9eb86df068f0210b9d973",
         intel: "7d0d87604e03438d7a24b23f868961d8f97c7b37d0b30694d371858f6a4f4914"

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
