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
    version "2.145.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "137588bb35421bbaf4c53cf7c906a21f8edbc75871fb77c718cb01fcc451734b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "80d3940788d7bfcbe141f1fce545ddb5a558a77cf4f8bc5c2cedf76de23f342d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
