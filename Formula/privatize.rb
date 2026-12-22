# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.2/privatize_1.6.2_darwin_arm64.tar.gz"
      sha256 "5a15d560226afa9d51877993b31e8756ec04086e58ef8d459a7ac05e3f9f3d58"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.2/privatize_1.6.2_darwin_amd64.tar.gz"
      sha256 "a1629336f1cd5e6b2127ffa2a0f11b79d7729ccb71b5d81e2114873e1382d836"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.2/privatize_1.6.2_linux_arm64.tar.gz"
      sha256 "3b3a930b4eda2a99b05a156c8c8691ffe1878b6299285bd1b34a2ceb27be5566"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.2/privatize_1.6.2_linux_amd64.tar.gz"
      sha256 "e139db1d9641d5007c8ee9c420fd326d557281ca6fb6e6fdad7d4fdad409083e"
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
