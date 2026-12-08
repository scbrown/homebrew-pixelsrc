# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.1/pxl-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "e1c2c5f8bbbd549972598137762f587a94dee7d55442fc3fd0361cc01d101f7a"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.1/pxl-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "6f68814d398fdf4e4a96f8cce780102042d259097d5022c798af4cd2e72d852c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.1/pxl-v0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0278be09152bdc824fe737a3cd30c993a3b6a339fbca1ee6b246507053745633"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.1/pxl-v0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "713bee5fd0c07af02065569efca2c8a6387afcd74b8adf103abd7c1eff29a348"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
