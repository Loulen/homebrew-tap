class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.16"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.16/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "7e98b11b03a1165884fe288f64a683808354c27b60479a82eec05d4846ed396a"
    end
  end
  if OS.linux?
    version "2.143.17"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.17/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "097afd4fad20eb62f5f0dbf794ae0b095c574c51be76af3e3605dcf92c14b504"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.17/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "27c6e5e6fc6792100744a97879bb24d652b485ff6ee9a62c2febc6657875338a"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
