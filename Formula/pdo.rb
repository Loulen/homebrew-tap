class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.7"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "575446a564b73aefd3e582de5ded39173e796ab3438f8c3d34b0abbf5881d593"
    end
  end
  if OS.linux?
    version "2.143.8"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.8/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1f611f475c3acd3d5c41af4f2c150e48ae5883fa3f2e37a7d29e948f9ad1080"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.8/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f1616c597cca0d98afd18d022e59763455d1b4f03b45815dccb27c8af4068cab"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
