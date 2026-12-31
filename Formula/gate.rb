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
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.16.0/gate-darwin-arm64"
      sha256 "9727803d9e1866cc92dbcbe72b829a6f35398587ae4d4c009caf2d0d02ec2bf4"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.16.0/gate-darwin-amd64"
      sha256 "74eeb085e454c76543720816656f27d37fae8714354c28c6ba0b3ff5eb1f90ed"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.16.0/gate-linux-arm64"
      sha256 "c30335f9a14e610cb0a31868a9d9c47e599ccd1e6f550710490963b84b773f16"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.16.0/gate-linux-amd64"
      sha256 "9512eaee00593831edac7502abe220b8040d353e5027a1313bfe5bd155e457d0"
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
