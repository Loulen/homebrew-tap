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
    version "2.143.13"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.13/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a95e31a8e9194da9d72a66b2e2bbd22ce364468c7faa035fe3c8aceabf453294"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.13/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d054bea45bf595cdbb1b261c63bc4fa5145f22d3280d600d1e32fc93fc884150"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
