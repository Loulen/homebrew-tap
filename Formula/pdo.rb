class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.144.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d67df4a35494c559274306abe3a80bdd55940e4b4291f99886cb88382088131e"
    end
  end
  if OS.linux?
    version "2.144.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9837a2e5a27abb4d87eb258fddda4bf69bdf4d2ae2951eaa5ac0b30f0c5a16a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "38c06e7f0578588e21f56e3c8ead253f899dfc424e81b4bab53a831b6e2a0c24"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
