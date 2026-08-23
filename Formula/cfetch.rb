class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-labs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.9/mac-cfetch-remote-arm64-v0.9.9.tar.gz"
      sha256 "a1104d815abd1822cd236723e6d955494417815ed5cb2963256419349d99ac74"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.9/mac-cfetch-remote-x86_64-v0.9.9.tar.gz"
      sha256 "ec391121743074bafe64806f3a45958636b4894f466305eeac5d8f4b147937b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.9/linux-cfetch-remote-arm64-v0.9.9.tar.gz"
      sha256 "a6e96f3a59f4839ab59ed0a0d21b5126ff61ee45a9654c05951c3c05d5abc422"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.9/linux-cfetch-remote-x86_64-v0.9.9.tar.gz"
      sha256 "195be878a4a22b68d2f81e90508030b17c6dafe325e8e2efc5880d0cadbd66ae"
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
