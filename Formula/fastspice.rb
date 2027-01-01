class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.3.0"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.3.0/fastspice-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "24a967ea86cb8849ca0963d818aff46cc19c4da452715771b3da2af3aa645a6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.3.0/fastspice-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85f8e30c4cfe3e7b43cfab34c2672a90e682dd02961873fbe0c3762d63dab41a"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.3.0/fastspice-1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4ebeb99f2ad041b5cf843f06b5b015a69015dfd7a309b34650b3c5fd160c2d6"
    end
  end

  def install
    bin.install Dir["fastspice*"]
    generate_completions_from_executable(bin/"fastspice", "completions", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fastspice --version")
  end
end
