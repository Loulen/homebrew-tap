class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.144.0"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.0/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "d67df4a35494c559274306abe3a80bdd55940e4b4291f99886cb88382088131e"
    end
  end
  if OS.linux?
    version "2.144.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.2/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8cf35785bf1d60e87477a69b635e7d44dd150ecf9463d5a19088065280311744"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.2/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aeeaa851102f1c38ccc3863a6d12290ea440af16b69ce57abebbf43581381805"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
