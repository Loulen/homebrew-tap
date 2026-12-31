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
    version "2.146.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "716ed0963bd756d69f7794c869f4c61e223a3c317479be665851b2b7faa9cc31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e731d031ffdadbe48ebc4835c9f5eeae30e1c2c53ba5034bf1bc289d40fbab9f"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
