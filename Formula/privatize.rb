# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.4/privatize_1.5.4_darwin_arm64.tar.gz"
      sha256 "951249e873db8a4f0fec45461e999923d2493dad9f91914da9db798ffb4b0c5e"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.4/privatize_1.5.4_darwin_amd64.tar.gz"
      sha256 "e937d3dae342983afe09c4e866d8bd97cd161ec4cde0771e3974cf7691a2382f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.4/privatize_1.5.4_linux_arm64.tar.gz"
      sha256 "d2fd0ab455256d0915d325c6d9156a37f420e9ee9bf4004cdc777fdbf7a1004d"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.5.4/privatize_1.5.4_linux_amd64.tar.gz"
      sha256 "406ea0e94147144babeed34049f9897051c5802e3c932ae3cdcd21244f96e9a8"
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
