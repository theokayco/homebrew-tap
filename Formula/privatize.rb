# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.0/privatize_1.5.0_darwin_arm64.tar.gz"
      sha256 "b23aa5c346f67375d9c3f7f2ae6684cc226a43dde7d0dbfad3ff3f90abfd2685"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.0/privatize_1.5.0_darwin_amd64.tar.gz"
      sha256 "71822052173c293c7e021cd52ac4ff043ac171cc2135946a18519695dfceab4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.0/privatize_1.5.0_linux_arm64.tar.gz"
      sha256 "eb686a0cdbca8e44b0a27bc29564f124a1b8599677ba06b9317c30976998da44"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.0/privatize_1.5.0_linux_amd64.tar.gz"
      sha256 "b5efc44f236f41a79612025c8ba57da06b8aa93f040546d0768c0ab0c0b41780"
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
