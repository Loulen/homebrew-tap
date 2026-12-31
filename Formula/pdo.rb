class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2769e9b9f35baf2acd32fab856315414bc5da25990c017fc5eb6f6ef84a8bd29"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6accf37896711f1c82143fd32553095a8f95766b67392cd7bc0b523f4793f5ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9342c85b58fa8af0703acfbd44f0819f42f9f77951642d9b080c8e8f245c3aa3"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
