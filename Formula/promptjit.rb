class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.9/promptjit-0.3.9.tar.gz"
  sha256 "fba9d66d8447d67db41dbe1905f72d98973af6b909880cf0b00af09fa827e7ff"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1eea475d99d4588a34b46dfc9f334a7452423bea7ec9132e75c30c5787f05be8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "12598604dc2cbcbfe642c3407da31063227f5fb70280d5e2c03ca7ef3eee7b69"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0a1893696b3e3216a9fd239628adfbd07905a8636d24b26a200e23a60492a46f"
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
