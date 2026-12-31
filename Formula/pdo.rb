class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.148.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "fae1aab50374b54587c4f54baf72e2dee799173d73a612c35f61df2d947cb936"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5817a340e4419eb66361957aa6205adcd5482b1cd70aed2c13e91953cef530bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b93e57bd63fe9442324791f904cd68b84ce7451cec59d9add82e54f8e5e3891a"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
