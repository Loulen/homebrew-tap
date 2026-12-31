class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.147.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "5bac77882cc84b55faa8da62d5a4ccb213c43d42eda6e5dd029efd7dd451f9f4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "13eb89030c877358c9f5ed6903d0c00915bdb66c9089d2effc44a3524dd98222"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9ed6972a2df4e6420a10cda6da698abd5f4f37a3a10cc2e5915a0ba55972ae3"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
