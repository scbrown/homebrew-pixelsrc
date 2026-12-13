# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.14.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.3/pxl-v0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "7d017f7695b576ecd641c3910e763013186a4d1f2664abc5fc7b8c322e6cd6f3"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.3/pxl-v0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "db560e702bd783659dbdec8fbf3f6fdd2b13b80adbb9436c67098a76548e720a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.3/pxl-v0.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f59845d335bad33cbeb2cc95cdf9366e8cd97f085aeb4cd8b97404a4d19c9f90"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.3/pxl-v0.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27dba03fb3f1e005b428a5d9aeb73e468f85bf155a779156d6e6330143c9ea77"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
