# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "Name the companies your devices talk to, from DNS logs and code, offline"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.3.0/privatize_1.3.0_darwin_arm64.tar.gz"
      sha256 "f45d01aa1eda811a9a78286b306c06651a31db2978bd45dfce6bf4c343562f6e"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.3.0/privatize_1.3.0_darwin_amd64.tar.gz"
      sha256 "11ce33f448fbc6d89020e9a0984070a6c4fc5da474318291ff6cb7790e1de7ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.3.0/privatize_1.3.0_linux_arm64.tar.gz"
      sha256 "7422bc0f6c0da34dec0673acc5a665206d24b5309950226d510473d85ac2db13"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.3.0/privatize_1.3.0_linux_amd64.tar.gz"
      sha256 "3bc277aead4d2edde2e3b48c85b57a4798aabbba7807b473a279c7ee6ba28004"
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
