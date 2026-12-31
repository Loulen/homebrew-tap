class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.18"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "94e6e79cd46ec3b217af272d8a1570776690aad35492c31ac15728904389730f"
    end
  end
  if OS.linux?
    version "2.147.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "13eb89030c877358c9f5ed6903d0c00915bdb66c9089d2effc44a3524dd98222"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9ed6972a2df4e6420a10cda6da698abd5f4f37a3a10cc2e5915a0ba55972ae3"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
