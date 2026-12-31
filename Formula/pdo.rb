class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.13"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.13/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "34287552c87b430cbe56b7dce48da55c63d5465364c3e2db64a5e70d8bf6974d"
    end
  end
  if OS.linux?
    version "2.146.15"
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
