class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.147.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "88bc2bd07bceb90e60f2457aaf79950bfb631aa16bda057258809e6e05879576"
    end
  end
  if OS.linux?
    version "2.147.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ba7ca945dd0f2039e16e2a2398410a4a4d3ff2a2bf0c3d028a22c66c0d62fd80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5716c5e282f08780346bc4a63f2d05312c10c35662045bbfb6837bae27329ff6"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
