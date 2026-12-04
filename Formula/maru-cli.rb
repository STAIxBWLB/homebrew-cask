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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.35/maru-cli_1.1.35_darwin_aarch64.tar.gz"
      sha256 "ea7cc34eb909178dee5ddb528bc8aa5b6c0a0ff2ba6f00ac2382fb5c42020079"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.35/maru-cli_1.1.35_darwin_x86_64.tar.gz"
      sha256 "fecd99a0cf969155f0e65f6be5eb4bb840f94e2f9adb2bf24140bb8715803c31"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
