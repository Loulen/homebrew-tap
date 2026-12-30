class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b65dcb2efce19d8d68d0cc1c26dc26e62824fc01a10bc4928d77a7e4465ba169"
    end
  end
  if OS.linux?
    version "2.145.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.5/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1a8106c8905d6a23660c0d00eed167257f8d0bb35e50c9f8f1fe22c68813b88"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.5/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "415100481dec1636b00f0dc1ae492cb58e59b1f5a6835c602dfcdcb0a44f48e8"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
