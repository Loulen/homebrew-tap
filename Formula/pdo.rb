class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.16"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.16/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "7e98b11b03a1165884fe288f64a683808354c27b60479a82eec05d4846ed396a"
    end
  end
  if OS.linux?
    version "2.143.18"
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
