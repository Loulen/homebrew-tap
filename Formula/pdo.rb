class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.145.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "b65dcb2efce19d8d68d0cc1c26dc26e62824fc01a10bc4928d77a7e4465ba169"
    end
  end
  if OS.linux?
    version "2.145.8"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.8/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ed42c07af83299757ce0103a9d047f388661e745401d89de9ea5502dee6e3647"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.8/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "14972dd49016495e0e361408cb2bcd942c58568b1cb02524e5649da17b2c965d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
