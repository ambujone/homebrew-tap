class Frugl < Formula
  desc "Language and compiler for fine-tuning, training and running LLMs"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.13/frugl-v0.5.13-aarch64-apple-darwin.tar.gz"
      sha256 "2c929ed79348883352061d79727030e1766a36cc17f0097a3db01d096aaedf71"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.13/frugl-v0.5.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce80213d585974595a112f6c39e9a367098597212c3ac63e08365fabd11d3306"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.13/frugl-v0.5.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebe08dbfe144b9f4353b5e6175a500e0ee2bd11eb98774fff0aac0d6c04988b9"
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
