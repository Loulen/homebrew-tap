class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.145.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "c05e997622cb695e19f3e8c7a9dc966da2d2988ddca29fa11787344349ee8e2b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30e7650bf656d067306a9e0ab5db3a95abc6d22c9ebafff7da4c67dd34e4cdfa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ea18782861fff0aef37eb75c8dbcea2ac03149122d8a7b62f7308068af222207"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
