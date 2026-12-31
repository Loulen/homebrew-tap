class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.12"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.12/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "9042536e87353688659bd9e3ca690b0dc0238210af0df8a462fc1830dc669d10"
    end
  end
  if OS.linux?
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
