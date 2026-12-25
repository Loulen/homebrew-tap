class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.5/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "0e3125db35563d625bd9ce4506b8e29f705b4503d62b3422c6ef0ddc316a964d"
    end
  end
  if OS.linux?
    version "2.143.6"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.6/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "441265dbd37baa373610f48c4e0975b0b711e8817df89a64576ab5b6d0a7ac65"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.6/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9295a2c64ad3e756f9b865c5b3a7668fd30218042d051f8a2687768221610064"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
