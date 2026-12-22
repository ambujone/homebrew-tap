class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.12"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4be5cc8b5b49653cf56c9f1bb3ec5c271ae624128248735ca8026208991f2cc5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d3b6a5e80eaee388181de5ede90f88ab1fb1a10345efa08cb319820be55ff9ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d1469d6df884f12f32083f92c591b987f88f0ae68f60fd429710f3b1e626ade1"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.12/frugl-v0.5.12-aarch64-apple-darwin.tar.gz"
      sha256 "25d200ed8c211bffc4878011e0601980173e51dad7939f53eb295551ab9b7d8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.12/frugl-v0.5.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26e9b172b454b9e339d2a319b50f330136258487f7e14b668d80fd56af08e2d6"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.12/frugl-v0.5.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d47d64a2798df032bc3a20f05da749245020ffd4db4745b9eeed7d79eea25b9f"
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
