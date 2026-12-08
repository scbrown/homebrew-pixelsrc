# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.0/pxl-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "d6ccdd316b512ec56fc3fd4dc6fa42a045a47224553a7a176babea68837138fc"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.0/pxl-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "e46e4f74195a3932d1ca49e7426b96dc726fa918a3742a4ca70080a064030e6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.0/pxl-v0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1a85010de0e91ccb5e31210c7dece36bc32f3eefa0fd08f06d4f75566526aa9"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.0/pxl-v0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff5df5a1e616f1a8bd5eca043016739b2b2bcd2c529be7e4b532912b50226eb4"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
