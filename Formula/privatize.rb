# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.1.0/privatize_1.1.0_darwin_arm64.tar.gz"
      sha256 "e5b1bb6aa1d35e45605ebfc71fb2173082f51928d00e437fb71c8973b14f2172"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.1.0/privatize_1.1.0_darwin_amd64.tar.gz"
      sha256 "ccbbc4022f7c22d7af9abdbe5cc14d85f5ac208c2b1a687c46ea4faedd677cb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.1.0/privatize_1.1.0_linux_arm64.tar.gz"
      sha256 "f5bf17803fb39d30da3167b9a2c4adf63b67c37968b2499823cdfc34310b2a3a"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.1.0/privatize_1.1.0_linux_amd64.tar.gz"
      sha256 "4ea2508d2305eb566c066a3f848becba4cf6aef4614311cb79b74c0bafefffae"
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
