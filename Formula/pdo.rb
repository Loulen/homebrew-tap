class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.147.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "3ae2d6db169dd98a42cfa91d557399b10fb26c924055e50b181810a42290978e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "68ef114060461489563061eff7738bcb311bb845cbd6bf6f916755228d365bce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d15065712a5835cc463cdd8cc98c303443a0e219b2186d8d0091d09f23c2485d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
