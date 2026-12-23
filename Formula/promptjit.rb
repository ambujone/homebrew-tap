class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.4/promptjit-0.3.4.tar.gz"
  sha256 "e6b2512a80535473c90c6a9a545788be36e2bc92cc53eb682f57f40457980d2f"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "03517bdcabe66f4d850d3adb7a217c69ab5214bb5a5bd174cdd19c621bf514c9"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f8c67ac9045176fe5bfee345ff30f887c038ca763153a09f449a4fce4549600e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2c59f845854aa686d6b51da041225b3edc7994c3cf017ce730bc94a2e4345a4e"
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
