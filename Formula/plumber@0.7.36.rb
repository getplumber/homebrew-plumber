# typed: false
# frozen_string_literal: true

class PlumberAT0736 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.36"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.36/plumber-darwin-arm64"
      sha256 "3d4e86a6e0c4c7347d581e4fc1581c6a57ec05911e27cae4ac4304f341e0a539"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.36/plumber-darwin-amd64"
      sha256 "4cc37b6d554fca08854dc86c8590eb2d08620d5205ee3305cbfca93c72dd6185"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.36/plumber-linux-arm64"
      sha256 "732861bb5a97a9add6a12e18beb33ff057e4d801a71f946938dfe3e88ed9e6f1"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.36/plumber-linux-amd64"
      sha256 "31a14b83e00d7096d04a912767a1045cd743eca7d8c0434a19b40cb7b9dddafe"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.36", shell_output("#{bin}/plumber --version")
  end
end
