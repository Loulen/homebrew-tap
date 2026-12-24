class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "5d6a6030bd4ed7db9198e532595368ee575f3b54dea033c6cbd9223068b58799"
    end
  end
  if OS.linux?
    version "2.143.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7821a74d28e479053172d25d35e38423713b57d3bfc775ada2db7207b63a50fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "db0b78f0e79d0ae07f61c1e90659e9a356c735ccbc5990689a86aa278871f744"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
