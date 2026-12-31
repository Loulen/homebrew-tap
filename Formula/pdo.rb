class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.15"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.15/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d6f3cb3f6afd108ca9be85404127f5fd40ac47860cb6d3dd65f53fc7d09bea9f"
    end
  end
  if OS.linux?
    version "2.146.17"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.17/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b3e7958c5494daa8eddd4b30f9f601ee6fc6ff6faa4708e15b7276a576b33c6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.17/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81040882a7d8fea43e6421bf1ce368c9cfb472c6c37b683f1a4bf444d1ef4bbd"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
