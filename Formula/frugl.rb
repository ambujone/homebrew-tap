class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.3/frugl-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "c79212cfe28beed100ca2960105026ed3975555c2a61e6c434f733ed4a161d37"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.3/frugl-v0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f666d29a49b23fd64b14ed38770201f1841bf7a91f0f695aa019f4264f2901ec"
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
