class Cfetch < Formula
  desc "Agent memory: ring-ordered recall over a shared brain, with native Claude Code and Codex hooks"
  homepage "https://github.com/corbet-libs/cfetch"
  license "FSL-1.1-ALv2"
  version "0.10.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-libs/cfetch/releases/download/v0.10.3/mac-cfetch-cpu-arm64-v0.10.3.tar.gz"
      sha256 "87e63dcc39a3a86db3027032f657db1451e92215d8e4738fd0481090c4f9ff8f"
    else
      url "https://github.com/corbet-libs/cfetch/releases/download/v0.10.3/mac-cfetch-cli-x86_64-v0.10.3.tar.gz"
      sha256 "41566c931a0501c234d681854c0c0bdd7addaa385303e51b8480b115a0213ee8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/corbet-libs/cfetch/releases/download/v0.10.3/linux-cfetch-cpu-arm64-v0.10.3.tar.gz"
      sha256 "9df833c9881e17554179a451a12ecad45dcfae1c2afb8a08e61b04fe7c9cf2d0"
    else
      url "https://github.com/corbet-libs/cfetch/releases/download/v0.10.3/linux-cfetch-cpu-x86_64-v0.10.3.tar.gz"
      sha256 "0da799580274b100b1a104be17095938269343b879bc061345cb36b6cafb5a6a"
    end
  end

  def install
    bin.install "cfetch"
    doc.install "LICENSE.md"
    doc.install "THIRD-PARTY-LICENSES.txt"
    doc.install Dir["onnxruntime-*.txt"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cfetch --version")
  end
end
