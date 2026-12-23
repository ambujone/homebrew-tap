class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.5/promptjit-0.3.5.tar.gz"
  sha256 "a6c0d01a188c6c06c4ad73b063c84f22f69e218750448ed9b322ac7929235616"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "212c48f740044d26c027527fb4399c346277ca4d9175e02775061f8ca5474172"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6fa323cfbc5f565599aec12f1c619472e1b5baf53507ead38bdd24dc72a6fa3a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3fb40351f0a57f438bfd0be15a85f93ed6624764814e3ab9127c8964a97c1f05"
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
