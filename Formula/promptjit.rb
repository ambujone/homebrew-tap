class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.7/promptjit-0.3.7.tar.gz"
  sha256 "cbf8552b0516b18f584d199e601b6c440e6d2081bdd570054b9df772a2757b5e"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "61b0fb7be4ea5477813fe6579e7f271e50d06c57d8326394b9173305ba56db58"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8bd98126d6b02ddcd5aaa60cd5389b6ae8c6db8538bd6b0634b26855c926e211"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "04bb21d22dc446c67f1a312f7f18f755ea7873c86268089b3629e5e22fce23bc"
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
