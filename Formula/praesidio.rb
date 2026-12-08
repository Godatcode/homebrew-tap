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
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.1/praesidio-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "36eda9486b68a51e7e96b68fe6275176e662a7343636e073adb0d1042981edc0"
    end
    on_intel do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.1/praesidio-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "694dad0417733425786516a9f0f42ec657de042f0b68ccfe8977fe7e25dfebed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.1/praesidio-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2fcc6c3222f5c4ad14c7f3571a4f1412c4916fdc06732d81ca088a120fae5193"
    end
    on_intel do
      url "https://github.com/Godatcode/praesidio-releases/releases/download/v0.3.1/praesidio-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff9a7b6c66e1aa5a363b0027b1813aecea7e5f6dd52b5b26efeafb13ab70915c"
    end
  end

  def install
    bin.install "praesidio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/praesidio --version")
  end
end
