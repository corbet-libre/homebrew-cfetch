class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-labs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.5/mac-cfetch-remote-arm64-v0.9.5.tar.gz"
      sha256 "aea2f35d3a11998f3e33756b0258c6235d402a33640147da497de3536b3e416c"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.5/mac-cfetch-remote-x86_64-v0.9.5.tar.gz"
      sha256 "a9167c41f400dacea8d677a5ee742f0994d438497f6bf8085bfd8dc6f478fc41"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.5/linux-cfetch-remote-arm64-v0.9.5.tar.gz"
      sha256 "8cfbe765b9b49699cec4fdec607482f88703ba02ab7b5da1be729e3adccc3f82"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.5/linux-cfetch-remote-x86_64-v0.9.5.tar.gz"
      sha256 "cc877c02282fe41f74bc9cb0ae17804b853bd223e76030cd2902e1fedd014233"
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
