class CeynoxWatch < Formula
  desc "See what a command really does: programs, network, credentials touched"
  homepage "https://github.com/CeyNova-Labs/ceynox-watch"
  license "Apache-2.0"

  # The macOS archive holds one universal binary, so both architectures
  # point at the same file.
  on_macos do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.8/ceynox-watch-0.2.8-macos-universal.tar.gz"
      sha256 "37533186dc76c61193b3f0af439b72eb3163b757ec87a9790dca36b9e23804ff"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.8/ceynox-watch-0.2.8-macos-universal.tar.gz"
      sha256 "37533186dc76c61193b3f0af439b72eb3163b757ec87a9790dca36b9e23804ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.8/ceynox-watch-0.2.8-linux-aarch64.tar.gz"
      sha256 "bdb9d6e9942772ac4e6698edd4105f1f325774348014667fbe720666f296e29a"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.8/ceynox-watch-0.2.8-linux-x86_64.tar.gz"
      sha256 "ddc4ef157524d29d82471793f49933fb5d7d210668743b77628534bb90a4137a"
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
