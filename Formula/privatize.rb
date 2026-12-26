# Privatize CLI: name the companies your house talks to. https://developer.privatize.net/docs/cli
class Privatize < Formula
  desc "See and block the data collectors your computer connects to"
  homepage "https://developer.privatize.net/docs/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.0/privatize_1.10.0_darwin_arm64.tar.gz"
      sha256 "ed2a6f7753b0677f2e0a1ca59c3e2a598192bd5e52a1a83f00331e1bf37e6dcf"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.0/privatize_1.10.0_darwin_amd64.tar.gz"
      sha256 "95d60305a95abcb3c700d5e195ff19856a4de6bb92c76b964c037897fe59bad2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.0/privatize_1.10.0_linux_arm64.tar.gz"
      sha256 "219b8d2fce4678de626dcf39e7160a7331dd0e73ad361852934dc03214ea52b4"
    end
    on_intel do
      url "https://github.com/theokayco/privatize/releases/download/v1.10.0/privatize_1.10.0_linux_amd64.tar.gz"
      sha256 "ec660171cf087ab776481623309315afb46ac7dfea4afc035ff2f17a8cd8e9cc"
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
