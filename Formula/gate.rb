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
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.12.0/gate-darwin-arm64"
      sha256 "ad25b595beae671d1532461009722bc9984e8a1d52be9c3faaed08bc98bd6de6"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.12.0/gate-darwin-amd64"
      sha256 "c4f74bc3cecb907cc6b0c85cf57a892868288f91ba508e02ca18815a40b83c3b"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.12.0/gate-linux-arm64"
      sha256 "7e80f9469cef8adfcf4648f3988c58abbaa63322d3c3069accbc4c70ee134313"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.12.0/gate-linux-amd64"
      sha256 "ff6aa7917d81e82b7b5e5780d4feecfe6f160da4cc2915503493b85b803484ab"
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
