class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/julian-corbet/cfetch"
  license "FSL-1.1-ALv2"
  version "0.9.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.2/mac-cfetch-arm64-v0.9.2.tar.gz"
      sha256 "609cdf3f62c1633bb9cda85b2130179a63f7417c08baed3354d7925f59518eaf"
    else
      url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.2/mac-cfetch-x86_64-v0.9.2.tar.gz"
      sha256 "7b6e991a99a7d9141f6eb958d0112b8344e05fe1666bd70dadac3825956f235e"
    end
  end

  on_linux do
    # cfetch publishes no linux-arm64 build yet. Saying so is better
    # than resolving to an x86_64 tarball that cannot execute.
    odie "cfetch has no linux-arm64 build; install from source" if Hardware::CPU.arm?

    url "https://github.com/julian-corbet/cfetch/releases/download/v0.9.2/linux-cfetch-x86_64-v0.9.2.tar.gz"
    sha256 "81723859e27cc1474b860195ac5c4b2ec56035ced3696320150b9ad456c9089c"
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
