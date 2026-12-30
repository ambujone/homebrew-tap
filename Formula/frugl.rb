class Frugl < Formula
  desc "Fine-tune, train and run LLMs on your own computer"
  homepage "https://ambujone.github.io/frugl/"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/frugl-0.5.17"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "03ed4fbcfa7f73ceb70a74872cb28eb22cf96e08e10a05366c6270882a2968d7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "171dffd54266a7e28234d293662c3b46220b0746c596a6bc0050e99d89423772"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4e51535b9f3b44d9d3744a06a4166e94724cba9db4a9c2426a7c157acbf54afd"
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.17/frugl-v0.5.17-aarch64-apple-darwin.tar.gz"
      sha256 "e7d42a442a6d6a44395df032f0525cd5b9621e9b04be9302fd61474ace77d0a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.17/frugl-v0.5.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b91420772d0023f76b78a4329169fb8f8de46ce3b2787bccd565330491224351"
    end

    on_arm do
      url "https://github.com/ambujone/frugl/releases/download/v0.5.17/frugl-v0.5.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "136d9247e1d307dad80de4de173c52f18683f0b2e988647274f84f25df9016a6"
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
