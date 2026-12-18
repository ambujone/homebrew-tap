class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "6f7414125d940389796329a6b8583672e40e62b61ab4a62fcc1244e6f110373e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "66f2e3a094fb976c5b5d09d8ef20c5f8ad7dd2c7dc7993447eb190224ee58270"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "642d6c49dca2efa8263c8ef28f128cb1703e73ed5556b814b671d2e78bfa6116"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.9/frugl-v0.5.9-aarch64-apple-darwin.tar.gz"
      sha256 "01fda52a5a3bfcf0c9536ba0a65f1ab1e2f03dd91185e34e23d6635a997b44f6"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.9/frugl-v0.5.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dffcea0e86d0af1143437365277df0100f1c32519e99441d61d2c05af5bc953"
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
