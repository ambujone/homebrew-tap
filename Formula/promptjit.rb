class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.4.0/promptjit-0.4.0.tar.gz"
  sha256 "f84c78731211fa75f1d662c9baab005311137316d8586259c6f2e6fc7111c3b2"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "eaba8994e16f9919a149a98f34d71544fcba8d64fa256301731d8895f28743c0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1201c01cc12fd2c9848303316701ee44ab2e1f0739972c9d2b01a7f137a827de"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b748d6808ee1bbedbaa3e602317c437f6070e3dcd697e25ed97479e87d1ac622"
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
    assert_match "Read 1 call from 1 file", shell_output("#{bin}/promptjit check calls.jsonl")
  end
end
