cask "maru-workspace" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.39"
  sha256 arm:   "f3ccfeb36b7c1066c528672964dfaf320aa1190bc92b7b8214bb1042e23b6f4d",
         intel: "227a9928cdb2ebfca40c1cf968a0049ee1d47204caa00d112b8a003caf6faa5b"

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
