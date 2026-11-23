# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.4.0/pxl-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "cb7b83b5d207553cdd076a46782ebf48fe3ee2e876d3eee3fb93c18ffbc9d1ef"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.4.0/pxl-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "cf7eb5aac89c7c88cf9c524735e60fc058a5c8494316ce5bf02d129caf1db815"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.4.0/pxl-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be168d62f8ffb606d141cdc87ab729a81b410110db25ecec1f137fe368e768a4"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.4.0/pxl-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0684244bc6ded9e8d4171f7b7de395a9805019d06209c15693ad160a7336850e"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
