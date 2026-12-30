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
    version "2.145.10"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.10/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7bb55c35f456c869aa9f855589afe6e1b52d4533297021888a77be4a2ff81274"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.10/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "104b06efa3603e8ed7090e594ccc77807fad916341bd693c4b1035d948b1ea3d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
