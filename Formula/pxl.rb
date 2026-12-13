# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.14.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.4/pxl-v0.14.4-aarch64-apple-darwin.tar.gz"
      sha256 "8d43c41a4452f4a76afe7a77bfc00de813cbf3763abb5d8ba182c88e5caa53d4"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.4/pxl-v0.14.4-x86_64-apple-darwin.tar.gz"
      sha256 "3cce19c8bac7c37957f423d08fa9d36cb9af7b7d3e73b0c9bfb236a712307ab1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.4/pxl-v0.14.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e59e1bb5cf8d83fc35cf57ed98166f1a892df975dee90abcc197b41ec38a3b59"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.14.4/pxl-v0.14.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eddd4708d42717020c2afd580aeaced2d20b256213ac179624dbbc0f9f293b3"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
