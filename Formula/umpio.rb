class Umpio < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/umpio/umpio"
  version "0.9.1"
  license "MIT"

  on_macos do
    # Desktop notifications under umpio's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.1/umpio-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "b041f5cc8661305ada81d5c2f3b0840bddc24596672b4faf64e3770285eeca42"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.1/umpio-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "590873084e2a33f82731503733d9c66d1935eafaea66d63ae025ce02f58d7228"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.1/umpio-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5caec93c1e2dcf721107fb7858cb6abb58721d34fd5e342d3f140296f7754ef4"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.1/umpio-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4e7f13862d4361b2eaf1488a946f94773ccdf678e4430e5d1779911a455c67e"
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
