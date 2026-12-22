# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.0/privatize_1.7.0_darwin_arm64.tar.gz"
      sha256 "a55541f4342da038016986fa0f46383702910076d5bb681dc47c30087c12eea0"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.0/privatize_1.7.0_darwin_amd64.tar.gz"
      sha256 "69db7ba83454acd88f9ce2db88288d90fb1c06d211656a5e71fe0d84e7c0aed9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.0/privatize_1.7.0_linux_arm64.tar.gz"
      sha256 "44a9dd704979a33a740d475aaf18b971eac7ea563fb7da28c35f59c2e81223c9"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.7.0/privatize_1.7.0_linux_amd64.tar.gz"
      sha256 "15c3b8aebd02b6c7528b9e77fb5387386fbe44da627b4d288cd022c2d94890d7"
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
