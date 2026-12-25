class CeynoxWatch < Formula
  desc "See what a command really does: programs, network, credentials touched"
  homepage "https://github.com/CeyNova-Labs/ceynox-watch"
  license "Apache-2.0"

  # The macOS archive holds one universal binary, so both architectures
  # point at the same file.
  on_macos do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.7/ceynox-watch-0.2.7-macos-universal.tar.gz"
      sha256 "5c28df96d7e056af2c2bc9348c41160c55be3126d8e2937ab19b7c93ca6b6331"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.7/ceynox-watch-0.2.7-macos-universal.tar.gz"
      sha256 "5c28df96d7e056af2c2bc9348c41160c55be3126d8e2937ab19b7c93ca6b6331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.7/ceynox-watch-0.2.7-linux-aarch64.tar.gz"
      sha256 "24caf853af6b3a41e1aebf09b843b83c3a136d094685ff7525415aa0b18e2490"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.7/ceynox-watch-0.2.7-linux-x86_64.tar.gz"
      sha256 "bc05f36ebb3cfef7381478898509727ee0ff9654da9bf9c862c963fa2377da81"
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
