class Umpio < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/umpio/umpio"
  version "0.9.0"
  license "MIT"

  on_macos do
    # Desktop notifications under umpio's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.0/umpio-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "ef3764bdae4c584d78a2d9c96b98f15257eb8cc8c334ad503db83796593d54a9"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.0/umpio-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef19fc2177fa7dbb88e4b541a0fa3098419bace5b0cb13e2dfc1691d9a613027"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.0/umpio-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06129d7c1c4b532413134acba8f9b1218ba443255323b76cfce2deed33ecca42"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.0/umpio-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "165dffff6105bea1c7b180ef0f5c00b63e211c6576f4ffc9066c7ed383202c4a"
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
