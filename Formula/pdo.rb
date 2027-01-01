class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "3331d596e7d82f1c0069590a15d86bbd159558e84ad77ca51eda89e300a9f7ef"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.7/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1ad6cc6b2ae097ca5d43731c556097d374dfe36f2d35de05b4ab1ae52d860d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.7/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e174643b4bf93956c43ee3ccc031045499fa28b0587d83befe4c59ab980954a1"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
