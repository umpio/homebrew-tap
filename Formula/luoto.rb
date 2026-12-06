class Luoto < Formula
  desc "Create and manage supply-chain-safe dev sandboxes"
  homepage "https://github.com/eetu/luoto"
  version "0.8.6"
  license "MIT"

  on_macos do
    # Desktop notifications under luoto's own name; osascript's come from Script Editor.
    depends_on "terminal-notifier"
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.6/luoto-0.8.6-aarch64-apple-darwin.tar.gz"
      sha256 "1aaf9073bf370dd675ca3b9995b24b8630fdb80663ac16f45847550c93361400"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.6/luoto-0.8.6-x86_64-apple-darwin.tar.gz"
      sha256 "e46e80126bfa7d9aab443a6b0c6f0f44caec0ecd3ddbdf6086e0259ed70d1598"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eetu/luoto/releases/download/v0.8.6/luoto-0.8.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fa8fb34f719e51dd47e547707d172525f84a24f2e7c6c4e7c5f902168d35677"
    end
    on_intel do
      url "https://github.com/eetu/luoto/releases/download/v0.8.6/luoto-0.8.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0acbac429f058436245ce08f78d17828f911e13100f61e56cc690f47891f5139"
    end
  end

  def install
    bin.install "luoto"
    generate_completions_from_executable(bin/"luoto", shell_parameter_format: :clap)
  end

  def caveats
    if OS.mac? && Hardware::CPU.arm? && MacOS.version >= :tahoe
      <<~EOS
        luoto needs a container runtime: Apple's container (recommended: every env its
        own VM), podman or Docker. For Apple's container:
          brew install container
        Then run:
          luoto setup
      EOS
    else
      <<~EOS
        luoto needs a container runtime: podman or Docker. For podman:
          brew install podman
        Then run:
          luoto setup
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/luoto --version")
  end
end
