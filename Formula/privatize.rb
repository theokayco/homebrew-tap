# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.3/privatize_1.5.3_darwin_arm64.tar.gz"
      sha256 "f47f2036d18025cd359706a2c2e00e6bacaada5189646f8960a5438b8065536a"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.3/privatize_1.5.3_darwin_amd64.tar.gz"
      sha256 "7e076dc2ffcf69ca8f6d9df5adfe6628eb8d716df6427636a384064c90e87efc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.3/privatize_1.5.3_linux_arm64.tar.gz"
      sha256 "e547fca781f222b582959a3d5e3ce2e1b174e5f6492b64c7bf55b655aea0eea6"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.3/privatize_1.5.3_linux_amd64.tar.gz"
      sha256 "6f15b4654f2375417674c3b4391008cd67667965ef0b1e9f4d5c4d89a158d649"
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
