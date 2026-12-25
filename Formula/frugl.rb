class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.13"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "19ebf4de0db81040f529bcdc407506c4d170cc7df8dc077e8585556d5ce9a43c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "133ef024214632342f781eac892601c73b6a05e4874716953b5358f488dfde78"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a9923c785104036693906ce9c7cfb89dc5f859e48fdc83cdafc5697a009eee2d"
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
