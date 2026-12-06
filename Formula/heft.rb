class Heft < Formula
  desc "Read-only Linux TUI that groups process cost by application, user service, and container"
  homepage "https://github.com/Rethunk-Tech/heft"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/Rethunk-Tech/heft/releases/latest"
    strategy :github_latest
  end

  depends_on :linux

  resource "completions-man" do
    url "https://github.com/Rethunk-Tech/heft/releases/download/v0.13.1/heft-completions-man.tar.gz"
    sha256 "47db41f19c2e9ace135698726d24315699874165d08901bb21b34bc5a5e56c25"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.13.1/heft-linux-arm64"
      sha256 "c4ce9f584c92bd9d049942b549394f80956483005b1b10b5e868e9ef43862d83"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.13.1/heft-linux-amd64"
      sha256 "f1f0f3d973954b42990a5f18a9b3fd67b63dc97a8f0aca7c6fa22f54117fe5f5"
    else
      odie "heft is only packaged for Linux x86_64 and aarch64"
    end
  end

  def install
    bin.install File.basename(stable.url) => "heft"
    resource("completions-man").stage do
      bash_completion.install "heft.bash" => "heft"
      zsh_completion.install "_heft"
      fish_completion.install "heft.fish"
      man1.install "heft.1"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heft --version")
  end
end
