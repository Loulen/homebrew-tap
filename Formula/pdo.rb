class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  if OS.mac?
    version "2.143.10"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.10/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "70cf0c6028367099559ca34714ee690a2f965c41251e5efb1e36494a7bc99bad"
    end
  end
  if OS.linux?
    version "2.143.12"
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.12/pdo-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f31d001134c8de5dc98220aedcb51b637bf12169f4e3ea6d48aca0d84c9cac0d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.12/pdo-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "996f434ab0c666d9a924eec79c62ee68e31558b1a380554453216703e80fa13b"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "pdo"
  end
end
