# typed: false
# frozen_string_literal: true

class PlumberAT0732 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.32"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.32/plumber-darwin-arm64"
      sha256 "186bfcfb9eda2def2ea9578f6739380a2aa71611c6f53d8b2b5727afd427b1df"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.32/plumber-darwin-amd64"
      sha256 "b5c200e033e6698b0470b1019290b42d4fc4c96434f83d4acf905a44c435e2a2"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.32/plumber-linux-arm64"
      sha256 "f39ba82b1bbafca63f549d1f93dae05996d1e57087af282d3b6217d4fc9c2c87"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.32/plumber-linux-amd64"
      sha256 "5e7b660cf12be7b1614d32dc1cf80f3b63cc5464147c264aa7b30203ea1d41f8"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.32", shell_output("#{bin}/plumber --version")
  end
end
