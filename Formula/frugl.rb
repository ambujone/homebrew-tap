class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7db589a707f7d607f65968e26a374121157f64d262bb6658c73a18beee09f392"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "73c60cdd7869ac567f7068a76e0de16b5b982bdb24409097cd133e1ac6d797b0"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3f904360f7ca7a40925a0812025abd97fe8dd55c243697e363a3898bdf4af1b8"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.6/frugl-v0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "f3600b56123360ddb6b9228c6907390b52cf142317954da0529795b4800b5c08"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.6/frugl-v0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a8b11e051fb8c72656730b32f5a9ad2986113b648d0fe847b451b83f78af500"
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
