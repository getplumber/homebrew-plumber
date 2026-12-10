# typed: false
# frozen_string_literal: true

class PlumberAT0737 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.37"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.37/plumber-darwin-arm64"
      sha256 "09b152feebf507cf0476658b87a0ae7e1b4e4575eddd5ce51229f922c00bba90"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.37/plumber-darwin-amd64"
      sha256 "ec77085e499b1db224d7ddc5fbb2f100451b6f607ef6288371b4ade4f47a8ea0"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.37/plumber-linux-arm64"
      sha256 "003b2e149392fafac5d8a573ffe1af7b06dd3c22ffe87579148dfa92ca72208f"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.37/plumber-linux-amd64"
      sha256 "b9faa58e282d5b7b638540f65068a379d8ce11ae86e6052e4d285c0c228a1602"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.37", shell_output("#{bin}/plumber --version")
  end
end
