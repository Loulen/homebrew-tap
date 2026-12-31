class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.148.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "be6fd1df2e9e317702e0da1a04afc8fab008f653e1172d589ca0eee464d8af17"
    end
  end
  if OS.linux?
    version "2.148.2"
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
