class Umpio < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/umpio/umpio"
  version "0.9.2"
  license "MIT"

  on_macos do
    # Desktop notifications under umpio's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.2/umpio-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "911a5eb8ebb6db448a92d10b8f52357903230f380e341a8f2b681df042c1a5c2"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.2/umpio-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "372dcbef99cf1517ec7338f9dc8e914e6096b2957d618c72c12b92e8cc03dd50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.2/umpio-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b64a256714d55525d719e385ae866dda2af9661dc498a19b6c965d7711ccd58"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.2/umpio-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5629c44f2960b140ffb4764a6e1318891d3e2f4ae1b140309b03cd291eb33ee"
    end
  end

  def install
    bin.install "umpio"
    generate_completions_from_executable(bin/"umpio", shell_parameter_format: :clap)
  end

  def caveats
    if OS.mac? && Hardware::CPU.arm? && MacOS.version >= :tahoe
      <<~EOS
        umpio needs a container runtime: Apple's container (recommended: every env its
        own VM), podman or Docker. For Apple's container:
          brew install container
        Then run:
          umpio setup
      EOS
    else
      <<~EOS
        umpio needs a container runtime: podman or Docker. For podman:
          brew install podman
        Then run:
          umpio setup
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umpio --version")
  end
end
