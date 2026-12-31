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
    version "2.146.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.5/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b9dba4ff672e7e84a72efec09dfac09113d8c61746c40e9b3ba2117072b8703d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.5/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41365f2c4e0934f38a89a778e1944c9bc39623f44b59366b020c7f4a29e50837"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
