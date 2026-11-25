# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.5.0/pxl-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f412a46cf01d9ccdb13f6675e45e2279e503ed4eef40c57c10097572daa8032e"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.5.0/pxl-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "67ad46ccc6824b25432b8c53d6b982f3d2e04534487e7058b9ac1afe36c3479e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.5.0/pxl-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6599c79658fad73cb696690632048ba9e1420cf2ec16c0fb751068c2b4d1fa68"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.5.0/pxl-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65c83acc46e112b3b008be46b324bf341be607082d655d1c7ef16cf999f8fa6a"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
