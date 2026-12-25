class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "575446a564b73aefd3e582de5ded39173e796ab3438f8c3d34b0abbf5881d593"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.7/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "744b54264ecf2bb5d0ae6faef2498f16bc5016481ca63199e3002c199353c461"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.7/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "35049ff1043cba3de65cf8a1434c7ba5e7ea549ce7fb0deeb30855ebca5c0f04"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
