class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "c05e997622cb695e19f3e8c7a9dc966da2d2988ddca29fa11787344349ee8e2b"
    end
  end
  if OS.linux?
    version "2.146.2"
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
