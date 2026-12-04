class Fastspice < Formula
  desc "Fast LTspice-compatible SPICE circuit simulator"
  homepage "https://github.com/xuio/fastspice"
  version "1.0.3"
  license "MIT-0"

  on_macos do
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.3/fastspice-1.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "643af8b9564c879c624eaf9177c0abb27b13a29389fdceae1b6906a7314c39fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.3/fastspice-1.0.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddc7d35a8524c0db297680619c1258b946fe7450e53f760122fa43c1862b37aa"
    end
    on_arm do
      url "https://github.com/xuio/fastspice/releases/download/v1.0.3/fastspice-1.0.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a5b8615d4985eda1e1bef5b353256f18dd928d9ce2a2535bd6720ef5ec822fd0"
    end
  end

  def install
    bin.install "fastspice"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fastspice --version")
  end
end
