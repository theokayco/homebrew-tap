# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.1/privatize_1.7.1_darwin_arm64.tar.gz"
      sha256 "e2de43cee1c3922fc91c61d091275ab4e37f97c2e9ca99d386109ee81f544540"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.1/privatize_1.7.1_darwin_amd64.tar.gz"
      sha256 "3ae8c31c55fc82ab912b1cd525f2ca1027783d4c2f4ff1e94f4523a8be7fb6f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.1/privatize_1.7.1_linux_arm64.tar.gz"
      sha256 "c84e0ac4567c1945de4f788b3f5f92768db9f420ab267311308815197674559f"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.1/privatize_1.7.1_linux_amd64.tar.gz"
      sha256 "d7f8b6b15375b2893a779ca570cefe087a37591394679f24157d584d37a219e9"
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
