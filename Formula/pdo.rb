class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.17"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.17/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b80acf7af730d762105cf2f57ed5892dcde834e715320be54343e057b48228cf"
    end
  end
  if OS.linux?
    version "2.146.18"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3866936b4535287c9bb664e68adcbae9758e6bce4304dba335695316dc4fd006"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.18/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4a6318ed2fffbd5b548453c69f6f1a5f791fcbc7cbd1ea6adc76075c52cf5158"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
