class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.149.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b2bd001be8b1f0107248a3706c70928f4215d979a60b0a4c414ded7747996bb9"
    end
  end
  if OS.linux?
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
