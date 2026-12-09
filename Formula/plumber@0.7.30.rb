# typed: false
# frozen_string_literal: true

class PlumberAT0730 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.30"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.30/plumber-darwin-arm64"
      sha256 "cf4bfc98d39a126c7a4062b0ee1f65286d71d321b1459e21614f1c1474877019"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.30/plumber-darwin-amd64"
      sha256 "c443fe286aeca57a683f3402b497720f3cf3a87849f97fa2d3cdba4c264a4f04"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.30/plumber-linux-arm64"
      sha256 "60aca77eddf4b485d91fc25294874859ae07fe7b574726d3fbbb04380e944b28"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.30/plumber-linux-amd64"
      sha256 "d249f0d3525b8ff9f376b8d9eac40d233801e5cc4cb7c768545fec62c4483d9a"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.30", shell_output("#{bin}/plumber --version")
  end
end
