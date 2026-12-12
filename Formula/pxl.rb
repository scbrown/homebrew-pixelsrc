# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.2/pxl-v0.14.2-aarch64-apple-darwin.tar.gz"
      sha256 "9b2907fa47d9b8ef6d7f6ea45196bdbfb0ad1e645054a28ebd50639f89a11afe"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.2/pxl-v0.14.2-x86_64-apple-darwin.tar.gz"
      sha256 "29751f3c862414be16822b3c40b67317cc8e0e77783df016296ba22980181d8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.2/pxl-v0.14.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5bc8bab4ee17a0f8ffcae854655e3f20a55b7ff43f039279870069e6e02c8833"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.2/pxl-v0.14.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4531966e39e4f4e142afcfcb59630273bf0c8aebb9b9478f9f0c28927585870e"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
