class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.13"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.13/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "34287552c87b430cbe56b7dce48da55c63d5465364c3e2db64a5e70d8bf6974d"
    end
  end
  if OS.linux?
    version "2.146.14"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.14/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "702c57aa37925b5f7bebe8ab28bb8b51a96bb3f4399db6469d5952290f14a03e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.14/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dc1ae44170b22b33a3b4315ce20906109b94eccd242532c95c4bed37dd9afee4"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
