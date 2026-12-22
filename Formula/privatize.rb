# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.1/privatize_1.5.1_darwin_arm64.tar.gz"
      sha256 "6d75a0f64366c21a221e4a8d1e5c92a9b2d451e0a6b39d4f0ae5ebfa867a430c"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.1/privatize_1.5.1_darwin_amd64.tar.gz"
      sha256 "3f56c51f62a11cd31d624e8ac6eaaf6173065efb07faf02fc2e55d2ffd8e112e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.1/privatize_1.5.1_linux_arm64.tar.gz"
      sha256 "d48fa0476f20bd87b34088cb5add42ef7cf360d36c4220c62059ebe9dfbd0dc0"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.1/privatize_1.5.1_linux_amd64.tar.gz"
      sha256 "da545a17a3edc9bdfa45d813d1daffc9e3ac23d25df29d3d6ddc5b51ec616388"
    end
  end

  def install
    bin.install "privatize"
  end

  test do
    assert_match "privatize #{version}", shell_output("#{bin}/privatize version")
    assert_match "Meta", shell_output("#{bin}/privatize who graph.facebook.com")
  end
end
