class Praesidio < Formula
  desc "Security layer for Model Context Protocol (MCP) servers"
  homepage "https://www.praesidio.live/"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt binaries from https://github.com/Godatcode/praesidio-releases/releases.
  # .github/workflows/update-formula.yml rewrites the URLs and checksums
  # below from each new release's SHA256SUMS.
  on_macos do
    on_arm do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.0/praesidio-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "880cbc9e59f90946695efa74b8509d854cdbf3b7d4437fa826c9f594290ab932"
    end
    on_intel do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.0/praesidio-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "5aeb0898530359db6ce901b34265e2004be10df2e3d71cd540858d343a9cbeb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.0/praesidio-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f86fccff6f4d3dc76056e2e2e9e41b205e2d6007d02203e83ef7967b82dc8c9c"
    end
    on_intel do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.0/praesidio-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93c62b5bef5170635d16135e746457f2b2a932b696f0b9fdb7ec060a0ca74ebf"
    end
  end

  def install
    bin.install "praesidio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/praesidio --version")
  end
end
