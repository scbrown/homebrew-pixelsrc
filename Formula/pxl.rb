# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.1/pxl-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "d0e0a4ef1b6d856bd8902f2e41a824b474de1169d0fa68e5f1d1da9226d21beb"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.1/pxl-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "0edfe15c1c2fec57dadebda60cfe67092d08d8562894a199f8934c8f2238945a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.1/pxl-v0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be19f061848ddc70f4672dfa81048136f6e54656d84e4a91c3fd27067cb1e5ea"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.1/pxl-v0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d78b0103a8e9c80bdf4999e2d0ccce29c055254816a8eeaabc3600d59eb8a7e7"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
