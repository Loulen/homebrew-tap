class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.149.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2ec7f68fe46207f071019a5255edbcce5adbc8a9c41187f1e9538bab6eb4e10c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4c5dfeb17dd873c4b56e3ff2fe03605d1629e4ba04bf0c28c373bdc91a053ff5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.149.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6c5ba593d6279bd2aaa0227dd1cfd26e87ccaf4b6e4acf8e3164838fbb334390"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
