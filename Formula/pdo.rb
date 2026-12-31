class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "be6fd1df2e9e317702e0da1a04afc8fab008f653e1172d589ca0eee464d8af17"
    end
  end
  if OS.linux?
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
