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
    version "2.145.3"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.3/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b81b96ff17d6de09e1aba50c4280b957d491255e1841f8939b3f6b1252e8d481"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.145.3/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ae2e679bceb26c865f3454c61fd6750bc1ed0c51e4ddb28daf97845d1e602f8"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
