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
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.15.0/gate-darwin-arm64"
      sha256 "1472f78ff1cb9d66d2e740a0c8a6362626c5a12c0887c5cbb33c59189e8abee2"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.15.0/gate-darwin-amd64"
      sha256 "341fb6bc03043c532937db0c9d926fd694414b8d41c5bbdfc30c4132660d8fe9"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.15.0/gate-linux-arm64"
      sha256 "25699ca0f928a01fe52519f8194b157be9a8bc4673aca3222ce6083e797a44e6"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.15.0/gate-linux-amd64"
      sha256 "50cfa229c71ec11630e4c3351cdc3e607eeafdda8c5bc130ad2e92ffb9a5a213"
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
