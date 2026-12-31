class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2769e9b9f35baf2acd32fab856315414bc5da25990c017fc5eb6f6ef84a8bd29"
    end
  end
  if OS.linux?
    version "2.146.6"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.6/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "97c8ce267e1ccb16cd109576ced87f559990fe051800b08b3a8462b3b57ded3e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.6/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ad33ea2160ba1df9139aa8d3fc008881c2cbe4b5e69dc39317c0d6e520e42cbf"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
