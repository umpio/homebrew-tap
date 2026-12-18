class Umpio < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/umpio/umpio"
  version "0.9.3"
  license "MIT"

  on_macos do
    # Desktop notifications under umpio's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.3/umpio-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "9cbbce9be7544ab1d29f55fc972ab36a6cd9836a4b1ad701f2753e8e6b0b9163"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.3/umpio-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "d29d21dd2dfdaaa07f525d25162376bcfbfc23d315294792a911ce2e8597ad9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umpio/umpio/releases/download/v0.9.3/umpio-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f15d1172c321412efe1dc9019db4480117ce20b4c2ba9fc5bfda6959facf096d"
    end
    on_intel do
      url "https://github.com/umpio/umpio/releases/download/v0.9.3/umpio-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db38181f70facc7eed7afd0eee888dd50706af3219e81fa4dab25c2ea47669a6"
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
