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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.34/maru-cli_1.1.34_darwin_aarch64.tar.gz"
      sha256 "fa4bb16b84c3a80108671409d2b8f8b2e08354100f738f937aa0a8c7798d620d"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.34/maru-cli_1.1.34_darwin_x86_64.tar.gz"
      sha256 "59386d975024da409c7d5cc94655a478e7f578ed1d92accb378b9ac7e34e1c05"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
