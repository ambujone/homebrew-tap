class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "3a7c938e83d218be6e6101d6d8ace94d7460cd50d912e6d15fa3586201210eff"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "25856ce55d68ed6f67c12c13b75c531df3ff1ddf0f675349da575c83988856b5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "92bc98374f5b933d3c2aafc026a9299961c9a9b978d9b754ba1ef93f6dd57a5f"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.4/frugl-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "5399d4ecce6ae55eaf1afd7284faf3bce7272df689a2e8c056087929d00f58f1"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.4/frugl-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08483c9fb159b517aeb227b519d88d734285a2e492875c1090b04e7c3ae69ade"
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
