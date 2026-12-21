# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.2.0/privatize_1.2.0_darwin_arm64.tar.gz"
      sha256 "0a92982c0f09970cdab444673e992b92c73f946b63b064f564cf50f102b55b88"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.2.0/privatize_1.2.0_darwin_amd64.tar.gz"
      sha256 "85baa348f58eac431e7f8601827df3d21e5ffa99754e374698a33660d9a7c271"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.2.0/privatize_1.2.0_linux_arm64.tar.gz"
      sha256 "9d7f6bcb6f5be103334c3c2512684c8f61d03399cb364c737f91067b524ec70a"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.2.0/privatize_1.2.0_linux_amd64.tar.gz"
      sha256 "bd2f3ae4483e06d033998179b81dd5eadf2d378577301edf98c8a35a77e3ac97"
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
