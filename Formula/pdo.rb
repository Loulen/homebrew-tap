class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.20"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.20/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "326c9347f06585ee0962a9898450255367242ac19d8d5f8a0dce3b8fdaefb8ed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.20/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee1982a68acd87194d1cd1a744064b3bfa773064253a677e0fabaf24d0d8ef04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.20/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "809fdda91daaec62fbd9b0831aae6337730a3b07f6ca2083f13a48e6210ae666"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
