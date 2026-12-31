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
    version "2.147.4"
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
