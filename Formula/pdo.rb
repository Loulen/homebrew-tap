class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "8924db0840791f61fa9336b3495d8fa3f6bb07cd9f62bb85d7555a191a900b10"
    end
  end
  if OS.linux?
    version "2.143.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee3835124959e1d20cf042597ac9544ca0b73bd80f908d1fd2cf2a3ef1d00615"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cc657fcb65fa0ca7752433ac2d4553643499d245046cf9d4273e6d2c01c38894"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
