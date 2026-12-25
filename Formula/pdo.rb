class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "8924db0840791f61fa9336b3495d8fa3f6bb07cd9f62bb85d7555a191a900b10"
    end
  end
  if OS.linux?
    version "2.143.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4721383cd383efd2b2fee3ce0b6632e9af3249515aa1e5d2fbaf52b454bea82b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bf1fb9c12e1169c48856e134acb390eaa88f6414691502eddeb9a77679222bd4"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
