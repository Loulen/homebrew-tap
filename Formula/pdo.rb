class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.144.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "bba4c6f5f827217104280156b4d37b495162408426dbc1212fe3d2683fd7b3d5"
    end
  end
  if OS.linux?
    version "2.145.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7d41b8ef81954a8c224870d1ec01a14229efdcf63eef666cf4a8ccbd11b7063e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "85276551b67aca52ffa461c5ffddae23db65dd771db26a652fd15644d7a89c22"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
