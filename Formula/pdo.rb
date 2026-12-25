class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.9"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.9/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "ce3e845f537e93cd2880b17ff0ddbc71f813dbdb1fd7bab185daf2560e665295"
    end
  end
  if OS.linux?
    version "2.143.10"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.10/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee5f564b341e87e9e89fad8c5357807d09a13b7e1135d5e35a7aecf5c86c13a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.10/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fdd3d73e09f9577b7ea568a643e3e52dcd60ec9c6f8a2a05e69583a3117a7e37"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
