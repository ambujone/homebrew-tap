class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.8/promptjit-0.3.8.tar.gz"
  sha256 "07948b8353512d3b4688ce251371cbb89e2870c580e2985446000214e9753412"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f53b3a33b5d798555d8e8eebb30f0753c47e77cdbc60fb5097005991a80181f5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0ba391518bd14698e7e87f867224b367c9d8b9ecdb3527b0cad823fa94ef2d70"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "770bcc50edba68fff4eb638dba7397e19102bed537f3cd029b6bcd67ad21c50c"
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
