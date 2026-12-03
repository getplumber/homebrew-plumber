# typed: false
# frozen_string_literal: true

class PlumberAT0727 < Formula
  desc "CI/CD security scanner for GitLab and GitHub pipelines"
  homepage "https://getplumber.io"
  version "0.7.27"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.27/plumber-darwin-arm64"
      sha256 "3f7dd8819cad9be702ebbbea09274dbce67cb9761f2c0813a98b89f22046541a"

      def install
        bin.install "plumber-darwin-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.27/plumber-darwin-amd64"
      sha256 "9fea88e5aa79f21387db8eac98c1bbc26ab548e103bae1d28660099d5e87d3d2"

      def install
        bin.install "plumber-darwin-amd64" => "plumber"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.27/plumber-linux-arm64"
      sha256 "d5cb5196cb2dab68dd44752c5e930001121c99be23601844806fc633d2110e06"

      def install
        bin.install "plumber-linux-arm64" => "plumber"
      end
    end

    on_intel do
      url "https://github.com/getplumber/plumber/releases/download/v0.7.27/plumber-linux-amd64"
      sha256 "7831fd99708d5e44c2d19f7d8e374bee92d076c04d3f633684f2481baf512f89"

      def install
        bin.install "plumber-linux-amd64" => "plumber"
      end
    end
  end

  keg_only :versioned_formula

  test do
    assert_match "plumber version 0.7.27", shell_output("#{bin}/plumber --version")
  end
end
