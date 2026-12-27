class Gate < Formula
  desc "Runs a project's gates concurrently, keeps every byte in a log"
  homepage "https://github.com/Rethunk-Tech/rethunk-gate-cli"
  license "MIT"

  livecheck do
    url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.13.0/gate-darwin-arm64"
      sha256 "8df7c5fd3e54febf59fa7cb019e541f8a6253bd0782682a35dc4b156c75834eb"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.13.0/gate-darwin-amd64"
      sha256 "e0690aab2270d1924fbd0f75a6930ed613c2603c8d6fd70983cd364d53ca3f16"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.13.0/gate-linux-arm64"
      sha256 "6d5250b0e6a5a0557ea748636718c40b0572ef7ccc7c2586e1bcf4f5bc7b7e2a"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.13.0/gate-linux-amd64"
      sha256 "e496d89f66144c753a0ce5863da6bafe410e27a3f0f3995dd142e40ea96959bf"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  def install
    bin.install File.basename(stable.url) => "gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gate --version")
  end
end
