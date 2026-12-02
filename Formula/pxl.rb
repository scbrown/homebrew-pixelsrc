# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.10.0/pxl-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "68d4623e9e382cb71b033e0c4be30b0d4384383daed537d46c2907d45fd5370f"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.10.0/pxl-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "86aa31ab70853bd79b7812f7c14ac3fdbeb92f38ceec81ca69aed0caac036890"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.10.0/pxl-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c375f94a97507a681f4b22f70a95e9e006fb08ee538c5f9c2b865b8684b17a8"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.10.0/pxl-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1f68be696032526cc56df06ffa4b13af6e699c50cc454112d002eaf9a3939a0"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
