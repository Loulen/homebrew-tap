class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.12"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.12/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "f1726c48adc8d62d2fb692105789eabc46e10667ad41794ba00d6e8640f51048"
    end
  end
  if OS.linux?
    version "2.143.14"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.14/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3f274645729af75edd01c923c2c3cd90b9898159ee0542d60a5d6fe2e2138e6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.14/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "74275a989c0c65e20c260fb2f97d601042e373d1cac6297b384e1773d4b3fa96"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
