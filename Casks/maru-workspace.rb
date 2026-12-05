cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.36"
  sha256 arm:   "17655aa108734704dfcb79635197bb1a391e30f4c69c3db688f79ab8a091c878",
         intel: "17677d442482c97b73b5829ad3828552276bfd942126b0f49440f3f6baacfd4e"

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
