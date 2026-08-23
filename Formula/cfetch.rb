class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-labs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.8/mac-cfetch-remote-arm64-v0.9.8.tar.gz"
      sha256 "5c7337cbb162d2ab39e72cb070b29b0f7a626a8ece5413bd30de5ed13dd23c8f"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.8/mac-cfetch-remote-x86_64-v0.9.8.tar.gz"
      sha256 "4ec35651fb24de61d0e4b47ce9c9429476ee04e56e1be39ee9614cfef5872bf3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.8/linux-cfetch-remote-arm64-v0.9.8.tar.gz"
      sha256 "4c4df34d254423c77842ca1839085b514312be171eb786f1fa2519faa6c627b8"
    else
      url "https://github.com/corbet-labs/cfetch/releases/download/v0.9.8/linux-cfetch-remote-x86_64-v0.9.8.tar.gz"
      sha256 "5ef796bdaee2a237c63fa49d671bea023857714144c079e4d83a23e557f76b5f"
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
