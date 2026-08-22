class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/julian-corbet/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.4/mac-cfetch-remote-arm64-v0.9.4.tar.gz"
      sha256 "7e290885664b9b4391233598bb7a43b120f65cf8e5e219b5907b52a82ba9b912"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.4/mac-cfetch-remote-x86_64-v0.9.4.tar.gz"
      sha256 "f1ac8aac49ce897df6dde8ad8a4dd05b39402f85356b4cd3eccda0a23659896b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.4/linux-cfetch-remote-arm64-v0.9.4.tar.gz"
      sha256 "8eaf90bb59d8609aa8e72395f0789c26be96a914737a9d4116e36a2dc569ffbd"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.4/linux-cfetch-remote-x86_64-v0.9.4.tar.gz"
      sha256 "7d6424ebafcaf910e95b95e54e3ca8ee037e0928b5178b23b9be0e675de19604"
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
