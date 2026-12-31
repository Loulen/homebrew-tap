class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "449ba0db13d2d3a45c08795f04fd289ebe1f9797a25eb37b0cd70a4a9121f399"
    end
  end
  if OS.linux?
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
