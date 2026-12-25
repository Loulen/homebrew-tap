class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.14"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.14/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "2fa5abc6a7513900b9fb48e829741626b664b6b993ebd3e43007bf79aef1e4a1"
    end
  end
  if OS.linux?
    version "2.143.16"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.16/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e46df04c436ac304877bc3c72c9857f4484e1cc438dd9821c52bd913aef35d68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.16/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "21fd7537143e0c5307dd30dc7315fc28045dd2f5a8bc13805a3aba32d30d8e24"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
