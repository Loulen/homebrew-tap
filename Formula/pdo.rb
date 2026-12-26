class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.18"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.18/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "41f5559bba9f44d29780965d2e2b3e7048a304f1afde5bc7c58abb98ca863f35"
    end
  end
  if OS.linux?
    version "2.143.19"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.19/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "07709a22f8422d59535ac60cc177a8aacf236d104865d54ded6b3bc9bdf8824c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.19/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f416de943ba2262a5c36bd00a9aae881ea17384ca327870cac79ed83a5d0382b"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
