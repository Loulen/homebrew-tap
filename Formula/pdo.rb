class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.146.7"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.7/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "e374f12b7567be73bc75676407a8a31e67d1bac13ad9008a0a2d610453532466"
    end
  end
  if OS.linux?
    version "2.146.8"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.8/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3975191ff9a2be719dcf7dad105c3aec25d083e791a85e3fccdc63000139b111"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.146.8/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "df89999e6ba8421e2b3f8e2964eb637aa5872a4edbd58fd4bc96e2ed423ed14a"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
