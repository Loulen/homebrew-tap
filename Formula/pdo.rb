class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.148.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.4/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "449ba0db13d2d3a45c08795f04fd289ebe1f9797a25eb37b0cd70a4a9121f399"
    end
  end
  if OS.linux?
    version "2.148.5"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5817a340e4419eb66361957aa6205adcd5482b1cd70aed2c13e91953cef530bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.148.5/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b93e57bd63fe9442324791f904cd68b84ce7451cec59d9add82e54f8e5e3891a"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
