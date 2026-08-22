class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/julian-corbet/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.3/mac-cfetch-remote-arm64-v0.9.3.tar.gz"
      sha256 "84f28a2cd3bbab6c027ecb8118d880d8044bba327946947bbc7f70d7c331ec82"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.3/mac-cfetch-remote-x86_64-v0.9.3.tar.gz"
      sha256 "12a74b99bf0d40152de6dde4e2103e0638f203557e598074a52703f6bc3dfd3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.3/linux-cfetch-remote-arm64-v0.9.3.tar.gz"
      sha256 "a4ebf46601b4fb60a1857c5a856ef67656d04a93b1ff528b805a8b159ce8220a"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.3/linux-cfetch-remote-x86_64-v0.9.3.tar.gz"
      sha256 "31e153f61179a459cdb9db78085e84194b09fe6813b962749f34413203c7e5bf"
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
