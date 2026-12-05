class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.2.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.2.0/cctx-darwin-arm64.tar.gz"
      sha256 "6591f2b9042c6be4b932d6599005617d144083769aef3a1d27e922fbf26e9090"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.2.0/cctx-darwin-amd64.tar.gz"
      sha256 "71a6ef5a081183daaaceed91d78fa1bbd8cca81d8ceca527c92bffde7cb3210f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.2.0/cctx-linux-arm64.tar.gz"
      sha256 "3d69ccd7b3f4d40c4734d1fa7eb0dc5c95b3ab77154161a8c9ca54ad6a1df9a7"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.2.0/cctx-linux-armv7.tar.gz"
      sha256 "c74ef36363ff72b3168ce77b462a2f99654cbc5e87ba96bbe3f185c3a1b6866e"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.2.0/cctx-linux-amd64.tar.gz"
      sha256 "7b062ef9ec5182d404b122ff77c0d7cf4091b2d76fd6991eccf7d8106d27d4ba"
    end
  end

  def install
    bin.install Dir["cctx-*"].first => "cctx"
  end

  def caveats
    <<~EOS
      Switching profiles needs cctx's shell function. Add this line to
      ~/.zshrc or ~/.bashrc, then open a new terminal:
        eval "$(cctx init)"
    EOS
  end

  test do
    assert_match "Version: v#{version}", shell_output("#{bin}/cctx version")
  end
end
