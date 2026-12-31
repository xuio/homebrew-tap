class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.2.0"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.2.0/fastspice-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a80f7d61b6f2566fdbf7cd136f5be6129937eea635e81c94e5f16af9f8814da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.2.0/fastspice-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60d5f0ee0999d6bfb60bbb2b03bb0f96164abcf3ac0d27edb74f6fba437826d5"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.2.0/fastspice-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98331b3f88ad6fabb1c47a88e340479818c1708dddc37b353e4566e5efdb17f0"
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
