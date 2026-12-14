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
    url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.0/heft-completions-man.tar.gz"
    sha256 "0efbff0dff39e15d68ccc1c5f025aa95b53f9c0918e19aa788039da97a38cff0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.0/heft-linux-arm64"
      sha256 "e94e07885fef44a80d07dc0c5a67b474f3ca53dc91915187986a2d4b1d60f4f1"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.0/heft-linux-amd64"
      sha256 "197789fc86c1c76b52ff6727be67e0ca631ae6284e81286ba9812b24d0acc34a"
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
