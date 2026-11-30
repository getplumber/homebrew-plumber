# typed: false
# frozen_string_literal: true

class PlumberAT0724 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.24"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.24/plumber-darwin-arm64"
      sha256 "21e29327f2e08e73b3d82002f5d099918467689c7c824ee9a63ff1aa07d776aa"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.24/plumber-darwin-amd64"
      sha256 "10e7b3808f1ea920b6a2a96c9fe582044cbd71f322b82c43177d29bf2c5d1fb6"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.24/plumber-linux-arm64"
      sha256 "12d942fe58d9d43b2f703add9b3ed0dac76cc795cdfda70cc54b32fa96fdaac4"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.24/plumber-linux-amd64"
      sha256 "b03aee661fbb105d75a329889f065f86b2a88dc1ade56ca9cc24e0b69f5ceb5a"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.24", shell_output("#{bin}/plumber --version")
  end
end
