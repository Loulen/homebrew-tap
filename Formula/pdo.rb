class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.141.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.141.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "1e5abf5b7c3b809e3e9697204423bcedae12a36b86f001db77358e0cf3b50cfa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.141.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4d2d475250ef6fcb90b3a321f84579b4110a3726295de4b58b4c3709cfc545ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.141.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "29ab710e4628705039dfcbbf55be24bf1b3c608bd4f71a518042a32fc683b828"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
