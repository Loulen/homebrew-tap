class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.18"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.18/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "41f5559bba9f44d29780965d2e2b3e7048a304f1afde5bc7c58abb98ca863f35"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.18/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "20331439cf8833b5c889e88c58073a7c4f01f6649961b0f1685d4ced2e984fa6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.18/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "75e579ee6e500047c78308dea662fb33e4e8c6d1bfa48140f56ac6d35eb1d6b4"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
