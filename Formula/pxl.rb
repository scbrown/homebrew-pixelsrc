# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.0/pxl-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "0f85642d8a2fd2535d428700e437c01ee77eb4b6a8fce0e759cf2377fa058c99"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.0/pxl-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "45f7c0effc93f6b9436c4e6de1a65af357ed9d544b6ed1f810277e4823099c13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.0/pxl-v0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbc943caacc443f9e6362dd0b81ee5397a0607d706274be7aea1ee3622951692"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.13.0/pxl-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86ba29dc2de0ff389160405bb6e6a75e3ad1a46bafb5e56d61602aa54a925a45"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
