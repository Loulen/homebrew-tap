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
    version "2.142.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b5549f10ea566abfede9fd7bae5866f4de97e65715449579f4b26aa44d74be71"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eb0c080190c502cea4e12bd137971801badfbb748229e1fa2be088cb016f0296"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
