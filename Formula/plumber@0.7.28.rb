# typed: false
# frozen_string_literal: true

class PlumberAT0728 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.28"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.28/plumber-darwin-arm64"
      sha256 "3f9bf8616a0c40b409e188e0725e190974c10ac6a8eb13a3f0fc484b85ce627b"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.28/plumber-darwin-amd64"
      sha256 "203bb8ec7baaa96df3b5f90c7c87fbf35aca21e5d06530e361ad74078292e9a4"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.28/plumber-linux-arm64"
      sha256 "b437b832bd1063454c026cd48031a00c6e333bd01a33143d760d82b189d6d873"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.28/plumber-linux-amd64"
      sha256 "01efa6dc603ec29d5083b7144a3a47678ae1f3bd23775742ab43b7921ef0a141"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.28", shell_output("#{bin}/plumber --version")
  end
end
