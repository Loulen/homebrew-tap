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
    version "2.145.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "68e7b30580fababcbfe34dc1693fc9ef8d26c99b01bae0164b60d73e5a6b3759"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e85a14be5c6db9ef33e0dad03f913e797c8b811b63372801ffb5e81d5d6109c5"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
