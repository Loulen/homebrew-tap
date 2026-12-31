class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.11"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.11/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2e5f93b9e0750ecfdff0e938f16a3e37d1a5878decafd26bfda81fa0ddf4c1a4"
    end
  end
  if OS.linux?
    version "2.146.12"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.12/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "238955fab0ce6be5637fd8f501cb01722f99f4009b810a82258d9bc62d0b04c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.12/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4e29b59de2e0564d6902374ee445402d03830cead47ea34e46217d909685ad41"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
