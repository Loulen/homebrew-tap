class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.147.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "3ae2d6db169dd98a42cfa91d557399b10fb26c924055e50b181810a42290978e"
    end
  end
  if OS.linux?
    version "2.148.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9596be125362534dde47690be31e75ef9c7d54782c34766a55eb55c80ef70663"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d72613cae63eb6cc1159146273e2964cdbc22d0975519583fa6e1938f4dd7ab3"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
