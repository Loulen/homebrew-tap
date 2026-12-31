class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.7"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "e374f12b7567be73bc75676407a8a31e67d1bac13ad9008a0a2d610453532466"
    end
  end
  if OS.linux?
    version "2.146.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.9/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ced9d6d2a519c616d4bb41299f728266b1138903aac1c22dc5f688fe60255e31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.9/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "28024a4e5b05006b7ae1a2f83898c85a620d1fba148aa93f7a0424ad57b9da92"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
