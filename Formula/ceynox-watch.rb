class CeynoxWatch < Formula
  desc "See what a command really does: programs, network, credentials touched"
  homepage "https://github.com/CeyNova-Labs/ceynox-watch"
  license "Apache-2.0"

  # The macOS archive holds one universal binary, so both architectures
  # point at the same file.
  on_macos do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.6/ceynox-watch-0.2.6-macos-universal.tar.gz"
      sha256 "e4f9e3b360e45afd4797c17e84637cd6040b888114d1924bc2d4c9e8bde45631"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.6/ceynox-watch-0.2.6-macos-universal.tar.gz"
      sha256 "e4f9e3b360e45afd4797c17e84637cd6040b888114d1924bc2d4c9e8bde45631"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.6/ceynox-watch-0.2.6-linux-aarch64.tar.gz"
      sha256 "83a11a4016adde2bda417abc253f71b94a389b4266b543ec1088ceb2c51cbfca"
    end
    on_intel do
      url "https://github.com/CeyNova-Labs/ceynox-watch/releases/download/v0.2.6/ceynox-watch-0.2.6-linux-x86_64.tar.gz"
      sha256 "8daf2b6e2ac363f1cce8b7d3ffac812831ef243af12ea4990f7e92cbe0f97b06"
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
