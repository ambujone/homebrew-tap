class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.2.0/promptjit-0.2.0.tar.gz"
  sha256 "e010fd6600f93fedbcc76020e1f32597dc236b4fd98e87e10dd6256b1f90f016"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "960afce3573890b9e4bf638cf04bec796cf867101d4efd4b06315dbbf80ecc32"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7b57b5e6ebd2bdaa60554acb42d7b58e8a83c50f93daf3fdfd0417eba3a915d5"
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
