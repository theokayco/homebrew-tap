# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.2/privatize_1.5.2_darwin_arm64.tar.gz"
      sha256 "16cf9ec604b0dbe64b6263d4cbc092167c3adb994f44d9ee006d229306e5e5b1"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.2/privatize_1.5.2_darwin_amd64.tar.gz"
      sha256 "ab9dd41a006d8b7cc61cd6ce4f3069b2b0d5cd048177c9533d9e454140181a3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.2/privatize_1.5.2_linux_arm64.tar.gz"
      sha256 "9c65ace9530d4c44c05e296343dd17a6fcf35140f3edd5e1146d9c5f47889eb9"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.2/privatize_1.5.2_linux_amd64.tar.gz"
      sha256 "a2949c1b4b1bc5348edef9f673cc08246b8814b0b1aff44a3de117eec0db7d3a"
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
