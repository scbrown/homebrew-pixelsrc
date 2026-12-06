# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.12.0/pxl-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d7aa28a615ce49921a989489c12907d64e15560c37df4ae445a5fa13b304d8d"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.12.0/pxl-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "caec2986120a54737cba57e226f8edeb4674992def35dd1b3dc596619a951fb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.12.0/pxl-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6e600c126eaccf42c7a27f0271a707eb69e6ba7663db897428674611afda455"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.12.0/pxl-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93b35f29f8cad2a2ee1677cb51412b5691dd9e280a7bba042018dcd0702c584f"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
