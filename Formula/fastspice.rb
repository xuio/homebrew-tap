class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.0.5"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.5/fastspice-1.0.5-aarch64-apple-darwin.tar.gz"
      sha256 "8466a37ab5354002229abe4d63783786ff9bce69406a807d3610a0ad1c8f319d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.5/fastspice-1.0.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5556d7383a6d73eb149c32eeb551601baeb3f92c9d624ee85a64164eaa5d32fe"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.5/fastspice-1.0.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91d7dbc4603bb0fb4a38eb1a61fd0c3de34e06a893fa42b7a9a7d8890985b76c"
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
