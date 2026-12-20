# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.0/privatize_1.0.0_darwin_arm64.tar.gz"
      sha256 "1faacffbbd4ee57d8d1b46a72e9d7046e6fbb2fdbc9d952dd5ba5236a5cf71b3"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.0/privatize_1.0.0_darwin_amd64.tar.gz"
      sha256 "05403a41ba3aceab3e5f163bf20d9345955bae55072389e4a7c583625a633b96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.0/privatize_1.0.0_linux_arm64.tar.gz"
      sha256 "813e3e9dffefb7d1973fc5b9c2e9e02dd146f3d39a514f780d56e208895a25da"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.0/privatize_1.0.0_linux_amd64.tar.gz"
      sha256 "92fa5b1ed722c5414b616358dabaaf8577a0147834744b08278cf3cb107f85e7"
    end
  end

  def install
    bin.install "privatize"
  end

  test do
    assert_match "privatize 1.0.0", shell_output("#{bin}/privatize version")
    assert_match "Meta", shell_output("#{bin}/privatize who graph.facebook.com")
  end
end
