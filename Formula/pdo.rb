class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.15"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.15/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d6f3cb3f6afd108ca9be85404127f5fd40ac47860cb6d3dd65f53fc7d09bea9f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.15/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cb75a17f0d8630860308dba1b8ce80ee424d50b15307a409cf88eb640c5c9809"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.15/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4a973402f90c41a4e527e4bdc62497d0fd8eac3d120cf85c3b9e0fdf824420c9"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
