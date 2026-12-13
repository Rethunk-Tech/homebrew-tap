class Engined < Formula
  desc "Local model door: the sole owner of inference containers on one box"
  homepage "https://github.com/Rethunk-Tech/engined"
  license "MIT"

  livecheck do
    url "https://github.com/Rethunk-Tech/engined/releases/latest"
    strategy :github_latest
  end

  depends_on :linux

  resource "completions-man" do
    url "https://github.com/Rethunk-Tech/engined/releases/download/v0.7.0/engined-completions-man.tar.gz"
    sha256 "11875c0a774dfd7bbfebb8115d9b3819768ffc9b282a0458f1648134bcc3c9e1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.7.0/engined-linux-arm64.tar.gz"
      sha256 "88cd954170b7079dd315d521b2c021cbea2927655239593b22d67ca15c9e0f1e"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.7.0/engined-linux-amd64.tar.gz"
      sha256 "fcd93af43a1a241196821de9d69dc642948e5bef4ad1b7a6d55b92128fea7e26"
    else
      odie "engined is only packaged for Linux x86_64 and aarch64"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"engined"
    resource("completions-man").stage do
      bash_completion.install "engined.bash" => "engined"
      zsh_completion.install "_engined"
      fish_completion.install "engined.fish"
      man1.install "engined.1"
    end
    return unless (libexec/"systemd").exist?

    (pkgshare/"enable").write((libexec/"systemd/enable").read)
    (share/"systemd/user").install Dir[libexec/"systemd/*.{service,timer}"]
    inreplace Dir[share/"systemd/user/*.service"], "/@ENGINED_LIBEXEC@", opt_libexec.to_s
  end

  def caveats
    return unless (opt_pkgshare/"enable").exist?

    <<~EOS
      engined runs as systemd --user services. As each user that wants them, link and start them once:
        mkdir -p ~/.config/systemd/user
        for f in #{opt_share}/systemd/user/*; do [ -e ~/.config/systemd/user/${f##*/} ] || ln -s "$f" ~/.config/systemd/user/; done
        systemctl --user daemon-reload
        systemctl --user enable --now #{(opt_pkgshare/"enable").read.split.join(" ")}
      A unit file you already have there is kept; delete it first to use brew's.
      Then open the address `engined --configsvc-url` prints.
      To keep them running after you log out: sudo loginctl enable-linger $USER
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/engined --version")
    ENV["XDG_CONFIG_HOME"] = testpath/"config"
    assert_match "agent claude:", shell_output("#{bin}/engined --doctor 2>&1; true")
  end
end
