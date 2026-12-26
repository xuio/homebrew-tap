class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.0.4"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.4/fastspice-1.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "f3f720749f0bcc8ddac1e33e0ec00d8eceecdc05595bb4875aa77136b2859606"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.4/fastspice-1.0.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "696b9a3db2e4f3ff50a0e5351978e4712fdd80f8d6596b6705c4436faad561fa"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.4/fastspice-1.0.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d5cf08ee1c3938956ff323d2b402518da544addf4ae16f698623041fdaf4225"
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
