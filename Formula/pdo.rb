class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.148.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.3/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2e3509b3434c1002406ef4209510ad03a54aaea61bd72f3cd44faed6314bb05c"
    end
  end
  if OS.linux?
    version "2.148.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f15d40bad4c548f67903658158fc78749920c94eb6a4d44697982642bebf0e0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1cd8af0362d8565f44bd317ecf1f177b60cc55f96bfe377f7a11fc1df6b813fc"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
