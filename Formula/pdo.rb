class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b65dcb2efce19d8d68d0cc1c26dc26e62824fc01a10bc4928d77a7e4465ba169"
    end
  end
  if OS.linux?
    version "2.145.6"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.6/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3d3594bbcc562ce597037dc803a75792b2056277f727c3c514d7d1f3c13640cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.6/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a6ec6b2ced77333d3f31ea5154c80ef834c210b0e1d6b09cb912585e5ca59c91"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
