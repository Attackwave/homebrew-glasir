class Glasir < Formula
  desc "Deterministic code intelligence graph for repositories, served over MCP"
  homepage "https://github.com/Attackwave/glasir"
  version "0.13.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.4/glasir-0.13.4-macos-arm64.tar.gz"
      sha256 "41855d6a0bdda7f0490fd8b5a8b683460250d299aa4196c49d8097cb15712562"
    end
    on_intel do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.4/glasir-0.13.4-macos-x86_64.tar.gz"
      sha256 "8c32b4a8038054b3b2634b3e71e93bab2cb6c1bdb0ba4e353fbb7b3b43ec5def"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.4/glasir-0.13.4-linux-arm64.tar.gz"
      sha256 "23f675bffcec4b43710c6aa6b143d96a1a79bc2eee0b5ff88d7f7d364bf7668d"
    end
    on_intel do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.4/glasir-0.13.4-linux-x86_64.tar.gz"
      sha256 "2e36c3604c656b2e3d0c0a73df8f6d9654a56fb98e1c1709ee66586a5de14a69"
    end
  end

  def install
    bin.install "glasir"
  end

  test do
    assert_match "glasir", shell_output("#{bin}/glasir --version")
  end
end
