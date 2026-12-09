# typed: false
# frozen_string_literal: true

class PlumberAT0731 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.31"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.31/plumber-darwin-arm64"
      sha256 "c6aabca80b5a877aad0414776ea02ced4ed580900aa9539fcfdda4126cd3fb15"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.31/plumber-darwin-amd64"
      sha256 "9d2a103387ad0a9f75611d72c1c1844ef5cf74a395dc04c19fd642553d88070e"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.31/plumber-linux-arm64"
      sha256 "24709bbc6b227711a4c2d1a4bf69c152e16aa030619943fbdbf161d832c347fe"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.31/plumber-linux-amd64"
      sha256 "db68586515c8c45265155bad53639e66f69b01633ad016b36f4377dd508da666"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.31", shell_output("#{bin}/plumber --version")
  end
end
