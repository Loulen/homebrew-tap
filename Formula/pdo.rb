class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.17"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.17/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b80acf7af730d762105cf2f57ed5892dcde834e715320be54343e057b48228cf"
    end
  end
  if OS.linux?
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
