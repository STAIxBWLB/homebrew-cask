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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.36/maru-cli_1.1.36_darwin_aarch64.tar.gz"
      sha256 "595910af68c2f4da0a2654ae5498a8586d15239a0c6338c2823ac0581e39e109"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.36/maru-cli_1.1.36_darwin_x86_64.tar.gz"
      sha256 "e2d1aac3526c211f95d287a56ee415c3bf40d49d777fcff4e4000adf4aa0b6a0"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
