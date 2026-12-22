class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.11"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "7a96a3015b0b9cb5ee6ddb62944733087f631b221c85df3fc269cd34f5c78955"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f5de67867ef8eb50dfeed9b3e861f2bc66965853f61fae8f474ffbc971d1f02d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d86ac1abc7c6e6a72eedaa55cde8b2ea2b1e6f77829da5bded62b8d5c14c10ad"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.11/frugl-v0.5.11-aarch64-apple-darwin.tar.gz"
      sha256 "5537eb9edf1ad4caae52801e6afa1f2a83814a76455c8f8b4a1595ab00d9a948"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.11/frugl-v0.5.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "184d38b265115d92da2210616ffe17d3e2c1124936276a3e39cf8875d4803d6b"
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
