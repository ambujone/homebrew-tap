class Promptjit < Formula
  desc "LLM proxy that moves repeated calls from a big AI to a tiny one you own"
  homepage "https://ambujone.github.io/promptjit/"
  url "https://github.com/ambujone/promptjit/releases/download/v0.3.3/promptjit-0.3.3.tar.gz"
  sha256 "d8263541657819255d60015c7e830ac501ffbd9fb7bf36e72954bcbbcd39afaf"
  license "MIT"

  bottle do
    root_url "https://github.com/ambujone/homebrew-tap/releases/download/promptjit-0.3.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6273642f057d7bdb47ba500ae996684117bfc2d03f6fa44dbc6179a00eaf4b35"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6247aab9a473002c206d5aa8b0c229dc2b280a3b37355609ed5c1e19aa28c791"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4f5d006d910de36ae6df679992be99106a1b6890bb5f1870cfbc5f9de97b15e5"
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
