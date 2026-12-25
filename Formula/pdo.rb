class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.10"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.10/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "70cf0c6028367099559ca34714ee690a2f965c41251e5efb1e36494a7bc99bad"
    end
  end
  if OS.linux?
    version "2.143.11"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.11/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c9754842645124220c975071f66c2708abd91354a917f8279080d6dea06274a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.11/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "39d71481e510976e006d4594c5f7d642d30959a96285fc84cf602bfc5d5221ad"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
