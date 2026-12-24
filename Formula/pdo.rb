class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.141.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.141.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "1e5abf5b7c3b809e3e9697204423bcedae12a36b86f001db77358e0cf3b50cfa"
    end
  end
  if OS.linux?
    version "2.142.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "380a411c9a6805dbd6f97cfc3d1c0d72b67317c9e76718c19adcf911771a655d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "09200455d9dfb200703495c85b82988ecb1dd8c0a611683e95da86817bc63844"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
