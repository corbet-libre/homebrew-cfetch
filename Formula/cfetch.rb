class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-labs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.7/mac-cfetch-remote-arm64-v0.9.7.tar.gz"
      sha256 "90aa149e3c606d9a7f202901c6da11a1b7cc7e8883444f1dd56068d2a53631e4"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.7/mac-cfetch-remote-x86_64-v0.9.7.tar.gz"
      sha256 "47046e54c87e163cec94b78da167ca6261cbeb06c7a2e5f412145880300270ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.7/linux-cfetch-remote-arm64-v0.9.7.tar.gz"
      sha256 "95cbeef017c3717cbef9fcd75b552f529fb92126102c3a1e85c6c0bad393084b"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.7/linux-cfetch-remote-x86_64-v0.9.7.tar.gz"
      sha256 "5adbc4e71c6a45a4fd7295911817cd92fdc7d12219551b9f64d2c6c485d694d4"
    end
  end

  def install
    bin.install "cfetch"
    doc.install "LICENSE.md"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cfetch --version")
  end
end
