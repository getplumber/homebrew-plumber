# typed: false
# frozen_string_literal: true

class PlumberAT0738 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.38"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.38/plumber-darwin-arm64"
      sha256 "11ec5f2002b287ba094ed9a212fbf774dd927536cba2dcaeafc30ec8d46f9bd6"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.38/plumber-darwin-amd64"
      sha256 "306160d5aa707189543aa176f5f582ba929ea1e13faa4e8035c0fee9ae4cda2d"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.38/plumber-linux-arm64"
      sha256 "cf0246a0f34f6160ac530f1bc39b1e77883b0adc89806edabff0b9d19e63db3d"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.38/plumber-linux-amd64"
      sha256 "60f597a2254cb33ddd8e68539cd92dba6507ebdbd4c9352547cc07bd9ca463d4"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.38", shell_output("#{bin}/plumber --version")
  end
end
