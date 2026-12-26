# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.9.0/privatize_1.9.0_darwin_arm64.tar.gz"
      sha256 "1014757fa82ae6d96bd1d2268c06fdda65a83cbc0bc050178562cd6738f385ad"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.9.0/privatize_1.9.0_darwin_amd64.tar.gz"
      sha256 "197542beea1dfeec8822cd7e3f21cbf4e8f2435671cd2be6aa690361303a91fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.9.0/privatize_1.9.0_linux_arm64.tar.gz"
      sha256 "df557cb040dd53d926baa47413b359df8744a7a0e7fcb08481590faa7fcbe0d9"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.9.0/privatize_1.9.0_linux_amd64.tar.gz"
      sha256 "287c8b3e2b35cc0c7c3aac3d457d43d6292485a02c26dcb55bc9c591a30750b9"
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
