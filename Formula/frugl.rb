class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "12542a2e56937d294130c705efdb4354948cb2558aee73ff97e2f8160cb6d4ea"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2eb546f3b5988e0abb2f3cea620c7c88ffc3284a4a2bd48e73f99d3bc1a45abd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "95cda5d3da6a55e60981aa93ab67953cc72771c661fc5e755321581196b56aca"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.8/frugl-v0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "983e08c6c7f61a5b56685a873243da4f773f6f58472a6453f709fa1282dcbf49"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.8/frugl-v0.5.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b0ac7cdb38f916607cc61ae1f3a499654f14a88d2568da4323bcba372d7c06a"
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
