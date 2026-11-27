# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.6.0/pxl-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1e919fd94df5870bd2c3a3ebd935696ff9b03f3526925a61d53201529aaf7c2"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.6.0/pxl-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "21bfb540bae3c7658d45f5e9c16243d035a37b3bb3b85967c49483a414fc1d64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.6.0/pxl-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d06459b868ec83ee456fbaf74dfd10cee11985606c4e424c7db29e785682f24e"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.6.0/pxl-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad69c5c8030e0b1dcc8a68eefa8d5461ed7c12bf44faf6803d536a9248996030"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
