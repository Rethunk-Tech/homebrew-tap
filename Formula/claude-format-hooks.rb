class ClaudeFormatHooks < Formula
  desc "Claude Code PostToolUse format/lint dispatcher hook"
  homepage "https://github.com/Rethunk-Tech/claude-format-hooks"
  license "MIT"

  livecheck do
    url "https://github.com/Rethunk-Tech/claude-format-hooks/releases/latest"
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/claude-format-hooks/releases/download/v0.6.0/format-dispatch-darwin-arm64"
      sha256 "e009358cfe144d714be46e2cd9213bb2f1f36abfe79af1de26585881e43b8ca7"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/claude-format-hooks/releases/download/v0.6.0/format-dispatch-darwin-amd64"
      sha256 "572a86cdbf6c04bf5ac3ebc953f15b2da3c504e01b13d60b8ee9c689d1b63082"
    else
      odie "claude-format-hooks is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/claude-format-hooks/releases/download/v0.6.0/format-dispatch-linux-arm64"
      sha256 "eae5537dbc43cf56afb851449e850c0d5ae0917d8a3a0819db83f983bc65ef24"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/claude-format-hooks/releases/download/v0.6.0/format-dispatch-linux-amd64"
      sha256 "afb10132c5d4e437d23c2a403362390527cbaea40c8b5ff1d4cc39ef717f25dc"
    else
      odie "claude-format-hooks is only packaged for macOS and Linux x86_64 and aarch64"
    end
  end

  def install
    bin.install File.basename(stable.url) => "format-dispatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/format-dispatch --version")
  end
end
