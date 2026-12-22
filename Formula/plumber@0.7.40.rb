# typed: false
# frozen_string_literal: true

class PlumberAT0740 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.40"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.40/plumber-darwin-arm64"
      sha256 "b94f69e16bff2ea46d345666d944a6bfa6e850f2fd57cd85c6eb4bc6588db416"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.40/plumber-darwin-amd64"
      sha256 "3aff841c40fcade7ee682d41a30ccddf5980d917eb95bf53a65d630a70ea8d94"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.40/plumber-linux-arm64"
      sha256 "e6329709623ce07e4584d8eac264660d0c72b9d9de689f60c79af1a47108ecd3"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.40/plumber-linux-amd64"
      sha256 "795610988b613014534eda98e6e3b503db8ce80f62287a08e3cb5b3faf7cc591"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.40", shell_output("#{bin}/plumber --version")
  end
end
