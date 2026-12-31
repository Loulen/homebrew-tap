class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.11/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2e5f93b9e0750ecfdff0e938f16a3e37d1a5878decafd26bfda81fa0ddf4c1a4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.11/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b80f4ec95eb75a79c703b1f4443cd685ac5f25d6ba07d599519ab62c2e6abf1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.11/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "db25ef8030a656555c447bc4ac41efcc9c03525b10da068f3ba314dadc1e5df2"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
