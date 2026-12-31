class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "c05e997622cb695e19f3e8c7a9dc966da2d2988ddca29fa11787344349ee8e2b"
    end
  end
  if OS.linux?
    version "2.146.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fe67b9e6b64f173c2384cbc1e4a65e14d14b1c9c6ee719a7c1ebd827a27e415e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "11360ee3b19ef46b43bff99d8c18f76a793135aa525482bc6612b2afcf0dbfcf"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
