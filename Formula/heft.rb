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
    url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.1/heft-completions-man.tar.gz"
    sha256 "48824496b3613a568aad4a12454b4372f7a3153f776015301643f25ae3ad91bb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.1/heft-linux-arm64"
      sha256 "ed847ed9c2a6a4d0157231446119c317fec585b136ee2b02542d7b247c3d2880"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/heft/releases/download/v0.14.1/heft-linux-amd64"
      sha256 "9a53faef466bb8ad9610762102ba510cb4e10becf6dced37d7bd3a74edf03385"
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
