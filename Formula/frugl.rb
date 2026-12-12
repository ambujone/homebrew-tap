class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c704bdbc4f8d28c5c72585d536d32520598f57137df6554f0636e5e772c29953"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2a37e41d3837063d800f72ab6b68b8c3f11a3d786ca6bc5bfbc4d1baca867215"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "00f6fa99e880d66452b012b4eea8e46e49f54e32887e053f1a138dea0066d88d"
  end


  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.5/frugl-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "1afd0bb0f7425a19bbd65f126cda527d2e842cafa51501ef445c52e1f734bfce"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.5/frugl-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb08b45e173035e7a12348c7332a619c8e62020053f885fb2ccdfb584527dfa2"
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
