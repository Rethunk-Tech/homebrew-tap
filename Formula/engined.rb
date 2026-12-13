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
    url "https://github.com/Rethunk-Tech/engined/releases/download/v0.6.0/engined-completions-man.tar.gz"
    sha256 "e3e68dbfb5cc857510dc1255a65843aac0a74658d62bb3412f37cdf822d62add"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.6.0/engined-linux-arm64.tar.gz"
      sha256 "3c27a5d67797fa7101db2ed74fbeb37b2b4671d8830663b97b0da0e802c9f169"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.6.0/engined-linux-amd64.tar.gz"
      sha256 "75b4f82cd3f6a7eda138b465dd61db2bcaa69364febfa7bf67be221327af8d23"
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
