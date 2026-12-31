class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.18"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "94e6e79cd46ec3b217af272d8a1570776690aad35492c31ac15728904389730f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3866936b4535287c9bb664e68adcbae9758e6bce4304dba335695316dc4fd006"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4a6318ed2fffbd5b548453c69f6f1a5f791fcbc7cbd1ea6adc76075c52cf5158"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
