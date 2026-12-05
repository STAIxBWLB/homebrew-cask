class MaruCli < Formula
  desc "Command-line interface for Maru Workspace"
  homepage "https://github.com/STAIxBWLB/maru"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.37/maru-cli_1.1.37_darwin_aarch64.tar.gz"
      sha256 "f9eee81f08953afe1a13765624e9b86db559c00aa378eb6998c8b9ecb2315665"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.37/maru-cli_1.1.37_darwin_x86_64.tar.gz"
      sha256 "08a84adc0f6eb73a553548f1f5afd1ab895b7a3615c132f6fcdf503d5c43ed0b"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
