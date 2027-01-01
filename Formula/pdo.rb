class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.148.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "fae1aab50374b54587c4f54baf72e2dee799173d73a612c35f61df2d947cb936"
    end
  end
  if OS.linux?
    version "2.148.6"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.6/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "980cc7a708b57bc513978af97d489c0df227cf66d768c0ead656cd6bd5a1c998"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.6/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "afab587c60d38312848e4f7193c059edc95fc296cabae7d74ce3e3a388972c16"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
