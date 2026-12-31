class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "9a4026c8907f335a83bb39986bb49eb935eb4d15070281ed6d0c5255bccea970"
    end
  end
  if OS.linux?
    version "2.146.11"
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
