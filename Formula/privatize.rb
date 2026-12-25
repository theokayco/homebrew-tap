# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.2/privatize_1.8.2_darwin_arm64.tar.gz"
      sha256 "299897759a420bb6864a1334b50dba60c9f087719670cd7201c0013157412f70"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.2/privatize_1.8.2_darwin_amd64.tar.gz"
      sha256 "2037e36694238c1a0bdbbffdfade3111bbc7060011b9b45d2fc4340b8f108ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.2/privatize_1.8.2_linux_arm64.tar.gz"
      sha256 "97eef5a0804d8ec7bb500f4cc7d5e347e1efc513b25e4cebc167edc980d45884"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.2/privatize_1.8.2_linux_amd64.tar.gz"
      sha256 "6e61612ac46a10f33eaa267e908a3aee5dbd8c1e2a25e4d37e27372395abb767"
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
