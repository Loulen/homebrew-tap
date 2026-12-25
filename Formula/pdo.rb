class Pdo < Formula
  desc "Prompt-Driven Orchestrator — a local daemon that runs and supervises agentic coding pipelines"
  homepage "https://github.com/Loulen/prompt-driven-orchestrator"
  version "2.143.12"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Loulen/prompt-driven-orchestrator/releases/download/v2.143.12/pdo-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "f1726c48adc8d62d2fb692105789eabc46e10667ad41794ba00d6e8640f51048"
    end
  end
  if OS.linux?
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
