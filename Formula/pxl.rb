# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.9.0/pxl-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "cfcb6762e327fd24625751ea143295b15e15ecfd058047484dfb834f0e624a5c"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.9.0/pxl-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "d15da1f0c6f773fd5d45dc86459cb43834dd2bc57a5579e504c6b44e003b79c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.9.0/pxl-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bf20ac33805b98289a2b7df5960e37f4fc590adf2410568415651fa0d65ad14"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.9.0/pxl-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0321c17d73d2cca8c781632d246bb8087b609dd215e7d7fb400452d741c55c1"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
