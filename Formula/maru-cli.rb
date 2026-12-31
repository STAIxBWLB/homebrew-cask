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
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.40/maru-cli_1.1.40_darwin_aarch64.tar.gz"
      sha256 "56f8c16625e83c93b3736e171a7c041f57e61060d47765f5d658212b596af8db"
    else
      url "https://github.com/STAIxBWLB/maru/releases/download/v1.1.40/maru-cli_1.1.40_darwin_x86_64.tar.gz"
      sha256 "cb85ea619d140ce878fd4301ee85a69cd7647c5b744317e38696df4af1843ce7"
    end
  end

  def install
    bin.install "maru"
  end

  test do
    assert_match "maru #{version}", shell_output("#{bin}/maru --version")
  end
end
