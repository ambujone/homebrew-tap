class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.14"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e7ad2951c972ef7ceb2e19ad37e6ba0fd83a8fddfce230ca551e138704ad62e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a079c79f1791d16e0fb3e4cf9e9dba58897502c1928dbc5644a44230397d307b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1e3ddca2adea5ea56298a7bb7b093d8fc8f914b76c1bc1d16380960589d689aa"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.14/frugl-v0.5.14-aarch64-apple-darwin.tar.gz"
      sha256 "31dfb0683eeef12b478240941e217bad1b9afa3bd0bd4412c9a042982288678a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.14/frugl-v0.5.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f5255c8ce7dc0a47b0eb484dd815f23b8acb3ddf297065e40d5290929348acd"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.14/frugl-v0.5.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "541d1be08374daed177406d8969e685278481a846feaf3be8919c2ddf48a1922"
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
