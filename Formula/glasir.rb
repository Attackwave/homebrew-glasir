class Glasir < Formula
  desc "Deterministic code intelligence graph for repositories, served over MCP"
  homepage "https://github.com/Attackwave/glasir"
  version "0.13.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.3/glasir-0.13.3-macos-arm64.tar.gz"
      sha256 "9efcdc89720d2a09e6bdfc23f5a26dcfc94d5e574bb1652885e7d4bd3aaf2698"
    end
    on_intel do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.3/glasir-0.13.3-macos-x86_64.tar.gz"
      sha256 "c3bdedd0b6e26301144906c874c42b3b5aab68176403ee316c63d22412eb6559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.3/glasir-0.13.3-linux-arm64.tar.gz"
      sha256 "d4244dd2081e1e81c959d7926ce869273c4289ad5a56b23160e08cc2a9a8be31"
    end
    on_intel do
      url "https://github.com/Attackwave/glasir/releases/download/v0.13.3/glasir-0.13.3-linux-x86_64.tar.gz"
      sha256 "87ac3e6f6b0bf29be2aade009058382dd83eba3a7c5369b9747c61fad4200401"
    end
  end

  def install
    bin.install "glasir"
  end

  test do
    assert_match "glasir", shell_output("#{bin}/glasir --version")
  end
end
