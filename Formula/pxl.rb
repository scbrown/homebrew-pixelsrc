# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.7.0/pxl-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "fc3bc29a4361a3b0b62e9cf68b5a0a2c837cf931537c07692a4b14841e74bd06"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.7.0/pxl-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "8fc5debf9aeff7b3c27b8c5d688fed111b975e83a505493cbd7dbddbad057a4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.7.0/pxl-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c0718495ce53d21af44678a3b58a7708fa828b62dadfec3519aaa1a785f8149"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.7.0/pxl-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30cb02bff107792b1b0f376168dbece7e69eff6eae9c24a0a8269efbf5cd8907"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
