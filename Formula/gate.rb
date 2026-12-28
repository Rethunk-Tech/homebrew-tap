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
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.14.0/gate-darwin-arm64"
      sha256 "bd99c760b7c7f38a180dc80b57423818bee3bce9be7ae608dfce9d9ea41cbc62"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.14.0/gate-darwin-amd64"
      sha256 "76bed26e13c84393e6b0c54a3e72eaf9a90399254969cbcaccaa9d7031996163"
    else
      odie "gate is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.14.0/gate-linux-arm64"
      sha256 "5a2cb3ee27ae30a68cfc30d15a7f3ee9ec8992b4a7fd72c4436999ab2f006ddf"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/rethunk-gate-cli/releases/download/v0.14.0/gate-linux-amd64"
      sha256 "e8a803d4f1d5de5c10d79fb69547abad91637371179f746d255600630dd57779"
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
