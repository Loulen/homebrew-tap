class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.149.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "89f3b7a321e7a832b0a76b47e999be8cb656a5b4b8060b60ab243b146ad7794e"
    end
  end
  if OS.linux?
    version "2.149.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "420780d0ad045353b811504298ba825bf39cf0286d20396a3176033c5ea3a7a4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9308a1d8d1f087b435f739057b4a2475bdeff7a4780054eaaa260fc9df40da97"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
