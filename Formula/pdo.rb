class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.144.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d67df4a35494c559274306abe3a80bdd55940e4b4291f99886cb88382088131e"
    end
  end
  if OS.linux?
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
