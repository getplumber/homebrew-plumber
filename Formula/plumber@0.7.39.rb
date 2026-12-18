# typed: false
# frozen_string_literal: true

class PlumberAT0739 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.39"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.39/plumber-darwin-arm64"
      sha256 "e053113b373f469a9b49c435d41de41070901900dd51cf6a02ae68898d89f56c"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.39/plumber-darwin-amd64"
      sha256 "b7931dd7987dfee77abcd4082811e867559cff5a60d75eb6d753a6e56ca9a5c9"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.39/plumber-linux-arm64"
      sha256 "072f4ffa2d3d32d6629d65c299db44c597a3758d571fd37856cb69eb34f288de"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.39/plumber-linux-amd64"
      sha256 "7e9f3fb216b18ba4b5b7baef8a751c95ec651d867820873907c17b52700ff375"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.39", shell_output("#{bin}/plumber --version")
  end
end
