class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.20"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.20/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "326c9347f06585ee0962a9898450255367242ac19d8d5f8a0dce3b8fdaefb8ed"
    end
  end
  if OS.linux?
    version "2.144.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f9e56038eabaf3acd5fb069891fc22e2d37237d826c9fdccdca3cafe8bbe880e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a32955a9efe1e60f7bfdf99aecafd47afd6b2bcf9277dc64f7378cb0a44781de"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
