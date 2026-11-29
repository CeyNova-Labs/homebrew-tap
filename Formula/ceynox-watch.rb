class CeynoxWatch < Formula
  desc "See what a command really does: programs, network, credentials touched"
  homepage "https://github.com/CeyNova-Labs/ceynox-watch"
  license "Apache-2.0"

  # The macOS archive holds one universal binary, so both architectures
  # point at the same file.
  on_macos do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.5/ceynox-watch-0.2.5-macos-universal.tar.gz"
      sha256 "a527b250195b6c6e5f3d80a8407499393ecf0294cf39292f75e9ad90c97c3ace"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.5/ceynox-watch-0.2.5-macos-universal.tar.gz"
      sha256 "a527b250195b6c6e5f3d80a8407499393ecf0294cf39292f75e9ad90c97c3ace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.5/ceynox-watch-0.2.5-linux-aarch64.tar.gz"
      sha256 "0b3ae0083d4447d2a98e7b7264b8ca39a5488a4aca4e7ab0070437d9f0018914"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.5/ceynox-watch-0.2.5-linux-x86_64.tar.gz"
      sha256 "2d7fe29d9b25dbd9601495a6a2b0ebb800bb716d1f4db44f6a8930df8b1436bf"
    end
  end

  def install
    bin.install "ceynox-watch"
    # On macOS, the Linux builds that --inspect runs inside its container.
    libexec.install Dir["libexec/*"] if Dir.exist?("libexec")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ceynox-watch --version")
  end
end
