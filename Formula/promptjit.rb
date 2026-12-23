class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.2/promptjit-0.3.2.tar.gz"
  sha256 "1dae69c90c14968c7adf11cf14cb394bf7ba52614de6999768f5c26cf8736cbd"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "966dfdc1e4a359f5d28684ba7df49fe9bfe2428d2709c794a1d72e1e903f739d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "78db118e22e6b7b52b13715754c8a1784e0cb1121c00adfc896d1ea1049b3ce1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1342b9dbcf6c446d94a28e3b194ace2c3f25ea221f562d6fa9f6b1bd7abc7ba6"
  end

  uses_from_macos "python"

  def install
    python = OS.mac? ? "/usr/bin/python3" : which("python3")
    libexec.install "promptjit"
    pkgshare.install "examples"
    (bin/"promptjit").write <<~PYTHON
      #!#{python}
      import sys

      sys.path.insert(0, "#{libexec}")
      from promptjit.__main__ import main

      if __name__ == "__main__":
          sys.exit(main())
    PYTHON
  end

  def caveats
    <<~EOS
      Watch it work, with no key and no model:
        promptjit demo

      See how much of your work a tiny AI could take:
        promptjit check calls.jsonl

      To train your own tiny AI also install frugl:
        brew install ambujone/tap/frugl
    EOS
  end

  test do
    call = { messages: [{ role: "system", content: "Sort the message." },
                        { role: "user", content: "hello" },
                        { role: "assistant", content: "greeting" }] }
    (testpath/"calls.jsonl").write "#{call.to_json}\n"
    assert_match "Read 1 call from 1 file.", shell_output("#{bin}/promptjit check calls.jsonl")
  end
end
