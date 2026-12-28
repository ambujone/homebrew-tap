class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.15"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "29979f5ff3c2ce3e35174c4b5bb4e014d0b7ee70ecc142527acd36e11fb7072e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "495f0acbeadca215f9adc5356972af7bcb3f0fed33d708f3ed5d015bb777fce8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "eed8eec85978eede775f737b796958101bb0ef141e8364f1f2a5be2b541bfc92"
  end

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
