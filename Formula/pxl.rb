# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.1/pxl-v0.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "0e8c0d1ed692ee6280e4433f89934ca37fd4a7594aaef511b70cfe0a6d151f87"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.1/pxl-v0.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "910fccb8743bf1042342e3a6b4c9c80539e19979a117fecfcef3376246e775d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.1/pxl-v0.13.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22745e18a74ade372c2fed955b0f2f66e128e5d41dbd1e1d6df3e4893c85284d"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.1/pxl-v0.13.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2872be8f2feabad65d9e5504d47b4e2b3df6155fac95d53b69d6d89201699904"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
