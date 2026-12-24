class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.142.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "1946f4e00b0e852b42dce92545daafcdb331235a4448cebcb6e3373ad6137873"
    end
  end
  if OS.linux?
    version "2.142.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cff7603868b4e4736e058fd4b2394feb9c47c19ec1513564d8969ad4b22709fc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1cbe600cd27156d0946e1a069483e707e693f533d6a86a8741c7d1a5556f539e"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
