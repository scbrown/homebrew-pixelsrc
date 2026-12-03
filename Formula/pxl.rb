# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.0/pxl-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "6aa92ef60b0574d7d80a884992cae79778f6585e3d22c3100bc2733e51084a74"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.0/pxl-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa8d459bbd46235f8465e858347ce48cc83a6fe5fe1fbd1070fdafbff8fe390d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.0/pxl-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "964b9df95ccba1268519d895630120a995c6eae8c60fcef4a74d99164b04a6a7"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.0/pxl-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02f67dfb3c4137a1ee993818c6037439097450fcb9d8c1ccfbd1b36f959bc6f7"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
