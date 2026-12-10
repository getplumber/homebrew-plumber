# typed: false
# frozen_string_literal: true

class PlumberAT0735 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.35"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.35/plumber-darwin-arm64"
      sha256 "867a7506934bc3832adb223be66e16b2319510a38f2eae2e8eda96260b9f1409"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.35/plumber-darwin-amd64"
      sha256 "e99e479c806f44c5539d23600a6ce64dbddcda68435f4d1a9733f2ff6d9eab30"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.35/plumber-linux-arm64"
      sha256 "320418876acb7f5717c1c8a534dfcb67a2595e613d0a040dfbaecd7cbe59532a"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.35/plumber-linux-amd64"
      sha256 "b6f8278e824f4e25323eb880f619645243175f83c0f5ad6d96d4078d79fc0b9b"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.35", shell_output("#{bin}/plumber --version")
  end
end
