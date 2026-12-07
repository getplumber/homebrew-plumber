# typed: false
# frozen_string_literal: true

class PlumberAT0729 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.29"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.29/plumber-darwin-arm64"
      sha256 "b19827be8a4dbc4b9efc967e0cc1a26c12d4cc555e91ca86347f22d884d46582"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.29/plumber-darwin-amd64"
      sha256 "edbffa000e81b298bbe520c964f26fc98784946d5acd2df8b1986de756b01ceb"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.29/plumber-linux-arm64"
      sha256 "c1807398916682ec4973f6a0415f224563ee4a8f26d29450fed569761f5034b4"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.29/plumber-linux-amd64"
      sha256 "c1d40a73252514178b8ffd60a8ca66fc669ea58acd61426f105ae991bcb1ef54"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.29", shell_output("#{bin}/plumber --version")
  end
end
