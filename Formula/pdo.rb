class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.147.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "5bac77882cc84b55faa8da62d5a4ccb213c43d42eda6e5dd029efd7dd451f9f4"
    end
  end
  if OS.linux?
    version "2.147.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "98b296078d8bbb0e8a9b11c640ef5e9af346763c952b14e442a5618d83733940"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d6c96521ad384a355a557450d36c86c73ca03838f4e27e734c231991ca2b22c"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
