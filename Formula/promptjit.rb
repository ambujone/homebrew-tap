class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.10/promptjit-0.3.10.tar.gz"
  sha256 "d921949ae323d835c01aa5eab6dad4a689dcd1ef0775f30edd01450c5aaccf55"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.10"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2d3df77749e44a624a2cd87382adb44248e5d8ce352e60139ac6ef1c43856288"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c72288c494f0c9ab4999ef6fb2e078facb031f53489a961e61a91de5527a9810"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ccf62d484800978f93d64f129b77e7b90457f9b1589dc044b1ec517b8ce5263b"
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
