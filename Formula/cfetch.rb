class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/julian-corbet/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.1/mac-cfetch-arm64-v0.9.1.tar.gz"
      sha256 "8b6e00662c27b4a0f9c1b1f4de074124bcc492d431fdfae4e2708b49e92f7dc4"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.1/mac-cfetch-x86_64-v0.9.1.tar.gz"
      sha256 "7739490b505196c5cba9ee57f2ee618d1008e4826baded913d576c99c2a39af4"
    end
  end

  on_linux do
    # cfetch publishes no linux-arm64 build yet. Saying so is better
    # than resolving to an x86_64 tarball that cannot execute.
    odie "cfetch has no linux-arm64 build; install from source" if Hardware::CPU.arm?

    url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.1/linux-cfetch-x86_64-v0.9.1.tar.gz"
    sha256 "5c76c9c6ae324e8873bfedf71ad412cddb49c73a733a398157cc9750f3497637"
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
