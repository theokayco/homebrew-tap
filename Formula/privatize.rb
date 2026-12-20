# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.1/privatize_1.0.1_darwin_arm64.tar.gz"
      sha256 "4abab637940889dd73f2b9ad06e4637808b1d32112c1a33092198ac32765508e"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.1/privatize_1.0.1_darwin_amd64.tar.gz"
      sha256 "33e970b02c61f7e70137ac54efea4bec4674a33fa1665b996633dbf31274b51c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.1/privatize_1.0.1_linux_arm64.tar.gz"
      sha256 "17eb628d42e647108b62810c0951e1af32aecca820ecf667932713c2f5fbb885"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.0.1/privatize_1.0.1_linux_amd64.tar.gz"
      sha256 "97673bd4684e60a867879d62ddf3048c3ca8c61e8e3458a62ef185ae011666e8"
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
