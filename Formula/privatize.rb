# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.1/privatize_1.6.1_darwin_arm64.tar.gz"
      sha256 "f223d997e9848e0d73e14fa4c5342d87ee7abc0a2edb41b1f3b019bf99c7b337"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.1/privatize_1.6.1_darwin_amd64.tar.gz"
      sha256 "ee8ed6d05182eb1340243bcfb5d996a3c69ea7e66210c4da0d13a7fc3e2badbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.1/privatize_1.6.1_linux_arm64.tar.gz"
      sha256 "7149263c34364b1257a7027f824b3eae9370af278293a7197fea50cdbaa7a15b"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.1/privatize_1.6.1_linux_amd64.tar.gz"
      sha256 "385c3cd3885f9a74cb1affdb40e05e630441483d0f2691c6772d934492a861ae"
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
