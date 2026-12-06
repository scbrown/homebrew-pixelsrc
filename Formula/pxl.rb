# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.11.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.3/pxl-v0.11.3-aarch64-apple-darwin.tar.gz"
      sha256 "e0c21a4b9137889d258a92b1a6da50e78fa97fe7c27f8fe148d71ec3901ead3f"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.3/pxl-v0.11.3-x86_64-apple-darwin.tar.gz"
      sha256 "a92f66d1d5351824a1358315f5cebdad0a6081db5ed0b891aed9a6a235f6ad52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.3/pxl-v0.11.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6133cdd831e153850cd8e52e70cc2b1129c32c666141e55254fe28b9d72514c7"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.3/pxl-v0.11.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fd2d9d4d97a94b3c5701548206ff6fd39faac6638484ba13318c785007c9850"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
