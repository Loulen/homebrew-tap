class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "1b1a76520dcd1d5cd7bf23867941cff48d4e4a7f486485578af3249d8d0367be"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a344c68db408fce98d492c5810a929eb6a773c16246e080300db508385995128"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eae08abbc06798cbdf43f0330cb8ce554fecf8ea303f150514b52bfa1d76ec34"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
