class Frugl < Formula
  desc "Fine-tune, train and run LLMs on your own computer"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.18/frugl-v0.5.18-aarch64-apple-darwin.tar.gz"
      sha256 "30048b4f08073547da2f6a23a38c80a7a77882091904c5e14ea12aa6bc08d89f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.18/frugl-v0.5.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cfc19d9a5719ca3b6a0530941388f18234cc06ff702e6797cb2d1914820b467"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.18/frugl-v0.5.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "244eda869d584f78e2ee156181665f0963a08a12afbd595fcd463b696de7ac3c"
    end
  end

  def install
    bin.install "frugl"
    pkgshare.install "examples"
  end

  def caveats
    <<~EOS
      frugl calls a C compiler (cc) to build training steps. On macOS run
      `xcode-select --install` if you don't have one. On Linux install a
      compiler and OpenBLAS, e.g. `sudo apt install build-essential libopenblas-dev`.

      Examples are in:
        #{opt_pkgshare}/examples
    EOS
  end

  test do
    assert_match "frugl #{version}", shell_output("#{bin}/frugl --version")
    system bin/"frugl", "check", pkgshare/"examples/tiny/tiny.frugl"
  end
end
