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
    version "2.145.7"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.7/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "45df893e9eda7c06b140c29f2514dcbffbff1ab2ed71d6f41a16200cd11f4e93"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.7/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "255a4513b5ef17458caf0862e67dac5715faf42bd0b39771aa689a4c574baf11"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
