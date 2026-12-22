# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.4.0/privatize_1.4.0_darwin_arm64.tar.gz"
      sha256 "403e0826119ed1c31e3472ca36f1ebe898d7fe9fdd4f2b7dbcd4d173ba308c25"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.4.0/privatize_1.4.0_darwin_amd64.tar.gz"
      sha256 "3b44dd5c72f9cb4a483709b61547289b733b85b402f3c2b9dbf0335b3ad31b39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.4.0/privatize_1.4.0_linux_arm64.tar.gz"
      sha256 "1f7cfb8d8a8b59cb6ae5cdab3d51ae07ab5fedf1a4a641f5257033d91412879a"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.4.0/privatize_1.4.0_linux_amd64.tar.gz"
      sha256 "6d00c6e686c1d3b4e274e2ba19abc88e26427907a3405c1465f362046114380e"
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
