# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.8.0/pxl-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "49c2e52086bb0b9be6972e7d60a6e61c384d6b062045d233d51c298511652278"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.8.0/pxl-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed17f1d8612871758b3c015468920a6893626cdd164bc1fd69568ee716c912bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.8.0/pxl-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f80458df801f5bbd9eea97a2a1b43572b961f8d99f08093d0120e3d22f45c35"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.8.0/pxl-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7316bf6e6d414a68d08476eea29739e2d6e6d3a2a2e90d86eb6082c88125286"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
