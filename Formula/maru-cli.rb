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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.38/maru-cli_1.1.38_darwin_aarch64.tar.gz"
      sha256 "054f6b2a5333b34fd05319eb63053035482708fe22b16306d5b5eb563b45e28c"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.38/maru-cli_1.1.38_darwin_x86_64.tar.gz"
      sha256 "0fea19600063f88f3d7c2e34d7b23fe23e85ac71364fe4e63653dddb6bfc78da"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
