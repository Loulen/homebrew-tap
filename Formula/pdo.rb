class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.3/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2e3509b3434c1002406ef4209510ad03a54aaea61bd72f3cd44faed6314bb05c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "705c112b2a037f5392aa82676f92aa917d5883ca519dc7d8f5f541bd9c8452e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5c5e138f1e2eea673004d31ee77e590b64e9c7f6a165a1a7b71ac2a2738d3f69"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
