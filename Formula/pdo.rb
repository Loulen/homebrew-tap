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
    version "2.146.10"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.10/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "551867841fe4d620ddc6c1d8e2ed71f7d3d94e19af84dda2076904398f94770a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.10/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f85b2638df4cff73247c32b54aca400d099f12db5df9f66ed10c2bfadcf1cde0"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
