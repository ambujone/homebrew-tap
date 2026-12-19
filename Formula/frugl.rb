class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.10"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "86c8f1d434cc5642387ea6944d4fab7945043b10d490cac82f2a99871155d489"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f7f5be8d8087c56a69af0616b2050ecfc6e91d205e947dbf466cf2de2223f705"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "aedad5d049ccaab126112c78e7e4562fb261fb2b1033e51dc95476aec3a58455"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.10/frugl-v0.5.10-aarch64-apple-darwin.tar.gz"
      sha256 "047dccebbbe7a4ec692b2ed0f6c0b683c87de59d994381cea4d1b47f24442744"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.10/frugl-v0.5.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f39e570c21a959db67940eb6a9329d613cd703097091c71f61f9ab9eb105ebae"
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
