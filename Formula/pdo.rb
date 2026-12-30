class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.144.2"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.144.2/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "bba4c6f5f827217104280156b4d37b495162408426dbc1212fe3d2683fd7b3d5"
    end
  end
  if OS.linux?
    version "2.145.4"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.4/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c888f9ad3d12a26ed79d1d5cec030772556f0007a5817e36b77ab9147c60966b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.4/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2d3a89224ef21ee644ba3219deb34d5988d5ed4fa6f2ca5ab25dc42878f9a97d"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
