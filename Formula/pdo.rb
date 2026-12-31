class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.146.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "e374f12b7567be73bc75676407a8a31e67d1bac13ad9008a0a2d610453532466"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.7/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a5e5cdca688bc4ebea3a4aabcd6fa1d66de2dbf6c1cc26da9ca929c52ffb194a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.7/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a333002cfc2547bf2764d12ae8720a250b970107c0a0c64b3c3f8ab67fc423cc"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
