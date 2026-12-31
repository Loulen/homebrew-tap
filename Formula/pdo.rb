class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.147.1"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.1/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "88bc2bd07bceb90e60f2457aaf79950bfb631aa16bda057258809e6e05879576"
    end
  end
  if OS.linux?
    version "2.147.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "521f8a72ea2d51e2f5a7a0bddcbc2b32ac627adae8444d0c20ecdba55cae1533"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.147.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2b1bf09a37972f56afc319d94b485cb08281ef3f3fce3b77c5c511851dff2f22"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
