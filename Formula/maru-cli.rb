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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.39/maru-cli_1.1.39_darwin_aarch64.tar.gz"
      sha256 "dffb2a7fb749896ab81fddda87b1a3190ede2fab00cc40ed80ef3319102bba3f"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.39/maru-cli_1.1.39_darwin_x86_64.tar.gz"
      sha256 "a6f377f961db2ada1bfa9689d18131b646c01accbcd49188242bd7d70e375f4c"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
