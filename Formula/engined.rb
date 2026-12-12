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
    url "https://github.com/Rethunk-Tech/engined/releases/download/v0.5.0/engined-completions-man.tar.gz"
    sha256 "37139fd480e5d4f4d635dbb75c4f9c587bb02eafa4df16200e77bf9f51782839"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.5.0/engined-linux-arm64.tar.gz"
      sha256 "0cccaac1a24e6fdc1303e8d4fbb765012c9b0dd7ce1e4661610634e7e0ae7472"
    elsif Hardware::CPU.intel?
      url "https://github.com/Rethunk-Tech/engined/releases/download/v0.5.0/engined-linux-amd64.tar.gz"
      sha256 "8bb2a9de691f3af0250ff7008ab9c2af7b59b6484444578c786797d3cda98322"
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
