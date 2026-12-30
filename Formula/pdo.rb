class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "c05e997622cb695e19f3e8c7a9dc966da2d2988ddca29fa11787344349ee8e2b"
    end
  end
  if OS.linux?
    version "2.146.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.0/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "66728769b57724944b57c3c0e539f41484cb6948f4319aa6861e7c3f4fdea673"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.0/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "12de71556c85451a3a196e6130d84f5583fffdb8a5d7cbc788af381f459b67a8"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
