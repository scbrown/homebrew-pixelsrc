# typed: false
# frozen_string_literal: true

# Homebrew formula for pxl - Pixelsrc CLI
# Install: brew install scbrown/pixelsrc/pxl
class Pxl < Formula
  desc "GenAI-native pixel art format and compiler"
  homepage "https://github.com/scbrown/pixelsrc"
  version "0.11.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.2/pxl-v0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "b99439127d61697e07a5f9a4503f3e6b08736dbb90f5c7c515f173ddc2120660"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.2/pxl-v0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "330e9994bb71355d494e4d1b8ec7b762624da1ab1032f301b824756030e6a8ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.2/pxl-v0.11.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b08d1f2ab683b3b75c401699c79fec39e07ded74498265420dc347129aa579a7"
    end
    on_intel do
      url "https://github.com/scbrown/pixelsrc/releases/download/v0.11.2/pxl-v0.11.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73f482e454edbd802d84b99027f65bf825571eae062cca6f534d80622d41b111"
    end
  end

  def install
    bin.install "pxl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pxl --version")
  end
end
