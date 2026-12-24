class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "5d6a6030bd4ed7db9198e532595368ee575f3b54dea033c6cbd9223068b58799"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "168d8a7c683afa855708edacf5211e2dc971eb942a137f19aea6121f3a24091c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a279d6951e474a5f41e821301842fdd9a61474aa8b87b3e13c17474712c244ac"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
