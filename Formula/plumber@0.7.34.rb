# typed: false
# frozen_string_literal: true

class PlumberAT0734 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.34"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.34/plumber-darwin-arm64"
      sha256 "a7b1d744bc549febd6f1ffe5615bc33492d5c75e1f73072fa755320b5220459b"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.34/plumber-darwin-amd64"
      sha256 "8f5aa3c85cee8b659a64a16447a457d828a5796168a2c8942f850c4c47c2f75c"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.34/plumber-linux-arm64"
      sha256 "7bc778408be2b16a483000f9202b7193ed6ac92873b89bb6436459a881513ed7"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.34/plumber-linux-amd64"
      sha256 "af17af9f0769a2700d07635c100097e8d7bec7fbebd58115e9fd1a06b2b6f670"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.34", shell_output("#{bin}/plumber --version")
  end
end
