# typed: false
# frozen_string_literal: true

class PlumberAT0733 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.33"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.33/plumber-darwin-arm64"
      sha256 "51a72689c5c3290eb45975beeb88d3a20932041390a861c2965695bd8146bbe4"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.33/plumber-darwin-amd64"
      sha256 "9a1745bc0a56e63ab5c255ed615d8fb9b0d26e61286901ac6ddc5d3e93accad4"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.33/plumber-linux-arm64"
      sha256 "303d6a1e5991db02c024e4808c5951712d1a58ac8fea244ff517c41c331f6467"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.33/plumber-linux-amd64"
      sha256 "b9208179fcadd0d5efdeafa3e955925c2ad19a841b9dfc1a2dfeb9bcfa286136"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.33", shell_output("#{bin}/plumber --version")
  end
end
