class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.13"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.13/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "34287552c87b430cbe56b7dce48da55c63d5465364c3e2db64a5e70d8bf6974d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.13/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "af5cf16c345aac448a122cc6dcc9f48c168a8a035bae41a9bb48f2e6277683f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.13/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5022b73569f27f8546536517892cacdb048378afdf218f8480312133a0924cfb"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
