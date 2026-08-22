class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-labs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.6/mac-cfetch-remote-arm64-v0.9.6.tar.gz"
      sha256 "47bbf01806e93cd43b6752b6612be1790542a3a01f1f61089cba1a00e371b0e0"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.6/mac-cfetch-remote-x86_64-v0.9.6.tar.gz"
      sha256 "3a140194a7abf644d51e39e634c01badd863b9a297d044a2afdfc6a4eb511720"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.6/linux-cfetch-remote-arm64-v0.9.6.tar.gz"
      sha256 "9161537afbd793a0b77000b4cfd8f15180f9b9720c417f6c9d4f6b0f8c12a8a4"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.6/linux-cfetch-remote-x86_64-v0.9.6.tar.gz"
      sha256 "85142b123705c81daab30feb9d2cbf4ff43b8e3f38227633b033e086aaae60ad"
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
