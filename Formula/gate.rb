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
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.11.0/gate-darwin-arm64"
      sha256 "62f6acb1a1574130729184a148e510bd04953700ee60ad358dd53566ff1729b7"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.11.0/gate-darwin-amd64"
      sha256 "7eef59ec273cbe6c68ef1b3542fa33440ab628bdb3d97bb0892131fde875d6de"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.11.0/gate-linux-arm64"
      sha256 "b219c387117eb78dc06e7ad05f9c24c9e88093c3fea022aedcb941d26ecf3efb"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.11.0/gate-linux-amd64"
      sha256 "37400b41da5428e871bc839a506ca25909309aae79bdf9614921fd0cfdb5d679"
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
