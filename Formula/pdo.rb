class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.142.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "e65024a9ce38e44c734f9478a3b0dab03f081096b52c6e498ec8481327ef3213"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cfb8223b31e4c3510b2fab3d76bd21a4fd86959b5be3880ed4d569229410ffa5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "32b723d4b8005950c3bc99bd83297bc92d2d12344d67f5abe9a7e08e11a6ae9f"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
