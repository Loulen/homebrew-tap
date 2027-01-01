class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.149.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "89f3b7a321e7a832b0a76b47e999be8cb656a5b4b8060b60ab243b146ad7794e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c8e50d32a248817ae7c3ab6bed0366cd254795f736197efc17f11cd1356d276"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eeb94bd78c1087c874f1763d76b6229227883bdda6190faf22e72bcf59950bbb"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
