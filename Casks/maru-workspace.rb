cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.40"
  sha256 arm:   "1fd57efc9afeddb26039a3a959d837f43f43fed21ee8d930eba79d6f0749ebb9",
         intel: "c74fd2e61c1776f878b0fd923e2079d1619db431899bc4d00770523c9ea2e059"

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
