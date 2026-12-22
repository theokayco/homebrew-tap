# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.0/privatize_1.6.0_darwin_arm64.tar.gz"
      sha256 "4e95fb5eb2ea56786219a32d567db648abb96921a22d3d50457628fcef4975aa"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.0/privatize_1.6.0_darwin_amd64.tar.gz"
      sha256 "d0b537efe1af97d8070af1763f4d0fa3b86b6a00d93841a2f0d5a470d81e4f8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.0/privatize_1.6.0_linux_arm64.tar.gz"
      sha256 "ad5c4cbfe9a50defaf02839e4f9ff909a53626b8719c9d9cf654679f1cb2a4c4"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.6.0/privatize_1.6.0_linux_amd64.tar.gz"
      sha256 "6f9eefd71d6fc7134c000370cdb208b1577d6d529c791b699c49403af24d898c"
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
