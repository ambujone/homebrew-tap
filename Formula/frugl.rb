class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.16"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5d3e6f0cdc1c52ae4f935873f4a65521b500334acd8f18876ce470c8b10b103e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6942f10a20f722e4f5cd5bce0ab10791765e1e27b71856a525ec22346cb7e55a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "57fb95c10daea738c7a279e93c9337538e06746b72925697b73ffde325b52320"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.16/frugl-v0.5.16-aarch64-apple-darwin.tar.gz"
      sha256 "99d7c91eaf968804fab2ae60da0a4e86478179b63731a1c1991143f431b71d2f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.16/frugl-v0.5.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8d1c55ad9c35b65f1808ddf1e88fcad4ddd01216e66f5839968a170f0bdf409"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.16/frugl-v0.5.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90a1922d5526eaa4f6e86dfb35fcfddc769dc1a22ad56d28c6fecdaff5029cd1"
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
