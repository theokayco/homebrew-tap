# Privatize CLI: see and block the data collectors your computer connects to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.1/privatize_1.10.1_darwin_arm64.tar.gz"
      sha256 "05f038c0429c4b124b2410b2517832a5c536836ef8513ec15d09a9d244f996f7"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.1/privatize_1.10.1_darwin_amd64.tar.gz"
      sha256 "ad3083cbbc30fae40966a7207177daec100806de972445b3d879572a0f561ceb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.1/privatize_1.10.1_linux_arm64.tar.gz"
      sha256 "22a958c3dffeca2756596eb637491d7b77f0b044f037940127042ad0b3f7519c"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.1/privatize_1.10.1_linux_amd64.tar.gz"
      sha256 "caa2a751edbac0be7342483e0484d875c96a90d569783a9ad2b8b8d784eda3f8"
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
