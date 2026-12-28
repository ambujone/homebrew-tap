class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.15/frugl-v0.5.15-aarch64-apple-darwin.tar.gz"
      sha256 "77980a46552ac86ce40240ba30c15bd98ca2c4e8eb706449007797c6ccddc168"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.15/frugl-v0.5.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ae7a5b65eefddf334d6d40a8f23678026f037c8a44bd0f0a2bea1b32f978a13"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.15/frugl-v0.5.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18f1be4e3bb2921eebca0040ab922dbcb088754f7b3a60caf8cc9523fff02d3d"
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
