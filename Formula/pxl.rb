# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.3.1/pxl-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "b8d24acd6437c15680a994dbfccd3903ca11f141cb720b05f0d43bf92ea3077e"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.3.1/pxl-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "a3a1b62c6494ea052d58c64d848c5b23bddfeceb71ad79253a87c9284b115152"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.3.1/pxl-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "539bba435fe28b1a49f9a79882c3c34ca0607e99e7732dd8f054c664edbbcb49"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.3.1/pxl-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3e22eb2da5846d75074c923233795079dffb15460c737d2b8a0dc2c197c41cd"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
