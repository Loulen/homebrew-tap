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
    version "2.143.15"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.15/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "028f665a8ef6a5e220fdd2fd806f51164d7c06f09a124d1afec10d531b3e528f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.15/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8d3dcc80a58440ff0df77642af3a5ddfe9e286c4979dda72133b996eeffb5871"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
