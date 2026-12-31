class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.147.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "3ae2d6db169dd98a42cfa91d557399b10fb26c924055e50b181810a42290978e"
    end
  end
  if OS.linux?
    version "2.148.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6a2d62274848a5b7fe0d307e5cb95becca3be26336987c88d8af9369fb923ece"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a37698bb7fa2ab81a26b15918597ce51167a94a0186d8bbbdc3d7c04a579e59b"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
