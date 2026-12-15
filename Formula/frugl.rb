class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "eeefdd73d48b64353c23af20ed44120b4c06e6edade7575dbe196c569e83c85a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cdf12acfaec23b0eb9101f3195574567d8c639f14541093b7d9d24d75c298e22"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e4eeb755b92221682f2db41794437e2b631e80164eca8d5baa946112417ff91e"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.7/frugl-v0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "c766f2526f4d9ef96e169a8aabf76965e5d4f70d10de6e286e2f8bc5f9bda423"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.7/frugl-v0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39d10e5a1adcebba9d48495a89bc7ed117e640c89618f64ca7dcf5255c4262c3"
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
