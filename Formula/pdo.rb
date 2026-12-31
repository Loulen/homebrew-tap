class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.15"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.15/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d6f3cb3f6afd108ca9be85404127f5fd40ac47860cb6d3dd65f53fc7d09bea9f"
    end
  end
  if OS.linux?
    version "2.146.16"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.16/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "63bae7b0304990a6b4770a0285b293c21230201d57336bf3f3f733f510808a38"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.16/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fdcf60742406c1dfe32d8aab25b1b1b0fcc469b7d8c4331f18f9459c4b73c9a3"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
