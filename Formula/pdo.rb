class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "ce3e845f537e93cd2880b17ff0ddbc71f813dbdb1fd7bab185daf2560e665295"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.9/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "440f27f498c63cb7a87dcbc6a474111225161ecc17ce025fe2440f53892e0b54"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.9/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fa46557982df387a6b80d652b90d11edd07983474f1f2a92e4ac008e28a2b02f"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
