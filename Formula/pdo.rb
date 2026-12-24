class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "8924db0840791f61fa9336b3495d8fa3f6bb07cd9f62bb85d7555a191a900b10"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eefb5cc7ba4f2508e5ffbf092f6ca1015382f562122ed2013f6054b55a62aa1f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "34f1dd392666e1a3f4e2d2b81e6c042efcb1307a01ba73cfa1ced600a6a22c63"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
