class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "8924db0840791f61fa9336b3495d8fa3f6bb07cd9f62bb85d7555a191a900b10"
    end
  end
  if OS.linux?
    version "2.143.5"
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
