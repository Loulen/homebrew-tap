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
    version "2.142.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.1/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e41a3e8fa93708c7129e80d6f8c290588d24b3909d021519a3f32ffa083732b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.142.1/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a23327ccef55236d6df2361056885c05c40b0612ad1cc152bf7b9a8c49285e0d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
