class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.1.0"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.1.0/fastspice-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9c06c449a01f1d3ba26622328599c68901bf0c0f74de72de9c52a328214e7eca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.1.0/fastspice-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f0402229be9b9dd6364c6258ec73e939ea845a6124b51787429437c6405cf2ed"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.1.0/fastspice-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f7295b573e515a00a88248ea53d12fb5c23bb6dac1ac27b6beb1291cdc30e0c"
    end
  end

  def install
    bin.install "fastspice"
    generate_completions_from_executable(bin/"fastspice", "completions", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fastspice --version")
  end
end
