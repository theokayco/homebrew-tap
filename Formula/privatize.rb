# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.0/privatize_1.8.0_darwin_arm64.tar.gz"
      sha256 "a59ca89d9f33673f8a3ecfd563b7b85cc053a122364701fd1d8f9b977b75f0cc"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.0/privatize_1.8.0_darwin_amd64.tar.gz"
      sha256 "ffe566acfe47234d0e7487ff3a27dc722caccf2ec6115ea03a0d998ca995da54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.0/privatize_1.8.0_linux_arm64.tar.gz"
      sha256 "8dc0249e13486fc35e52350746de925e9bd19718123aaf380ba21e21d395ca54"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.8.0/privatize_1.8.0_linux_amd64.tar.gz"
      sha256 "dafc3f51cc301bfc5f388aee7db7fb64de2dfe859db854454495e086e31db42b"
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
