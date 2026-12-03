# typed: false
# frozen_string_literal: true

class PlumberAT0725 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.25"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.25/plumber-darwin-arm64"
      sha256 "36e45fb3a87b67e98cb1b13c053b10c85c54997b22e3c0ab00614430097a3de8"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.25/plumber-darwin-amd64"
      sha256 "82be5fa3ddd224e2a99b03d76582db45cb9bf2ce37c9177de62b6ce31756e82b"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.25/plumber-linux-arm64"
      sha256 "cb1b210de2b6e9b2c2e15fd2991a2a032ebe836a893d6aa2d6d67db478dea7f7"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.25/plumber-linux-amd64"
      sha256 "df053f71846330ee6ccbaa42b320fed9ffd5699f16be26c2e83dbf302b7a3119"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.25", shell_output("#{bin}/plumber --version")
  end
end
