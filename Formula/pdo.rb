class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.5/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "0e3125db35563d625bd9ce4506b8e29f705b4503d62b3422c6ef0ddc316a964d"
    end
  end
  if OS.linux?
    version "2.143.7"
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
