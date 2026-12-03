# typed: false
# frozen_string_literal: true

class PlumberAT0726 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.26"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.26/plumber-darwin-arm64"
      sha256 "bda4e9f6b9e520fb8067b72084f9102b3072116507070b25c1240b3ee109b09f"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.26/plumber-darwin-amd64"
      sha256 "4ede07bd6eb201404d08b61c854fce17569ba32bb68903fadfd5533236c53122"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.26/plumber-linux-arm64"
      sha256 "e28f9e557ac8e78bf4d0ea396549dd0bd44129ea18a059aafcae993d043017df"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.26/plumber-linux-amd64"
      sha256 "283927dc193350802764f6f7555038d3941e5764e34bc8d0e3355c7af2901023"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.26", shell_output("#{bin}/plumber --version")
  end
end
