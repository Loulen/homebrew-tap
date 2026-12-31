class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2769e9b9f35baf2acd32fab856315414bc5da25990c017fc5eb6f6ef84a8bd29"
    end
  end
  if OS.linux?
    version "2.146.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ff1562117c2bd12e061ed0d6f2ed4eb2b7fae511e0ae1a6823ced2e3f8c867b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4f40c4802f46b3b9117bb8f71795d62261ef59dd06d827050478d98840a21254"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
