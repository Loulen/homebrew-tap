class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.5/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "0e3125db35563d625bd9ce4506b8e29f705b4503d62b3422c6ef0ddc316a964d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.5/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c14ffa78c5108f32334e425548bb5c7accfc2b7b6232d5c7263830f1f2927c16"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.5/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f2b277519d3c89b8b327c2184469124c22ded915cdf9ad91f4250b90d991d799"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
