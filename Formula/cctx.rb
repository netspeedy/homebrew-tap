class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.1.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.1/cctx-darwin-arm64.tar.gz"
      sha256 "7c27b41068d17f0fb0f58b9921d6fa1f07b1d4ecde8c7ab28460bdabd3fe9b01"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.1/cctx-darwin-amd64.tar.gz"
      sha256 "4b4bcecffaf809f60bb592959d49e4020376ec146d59ac863deb37d43057eba8"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.1/cctx-linux-arm64.tar.gz"
      sha256 "e06d733281ed197f274dc769875afa180d8f5def0eb4e2c2a704a40cd97ffcc2"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.1/cctx-linux-armv7.tar.gz"
      sha256 "647545f0adb151fbf682590a9ed660b7fd9fb7905aa5f8aa9c8e5ed768788551"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.1/cctx-linux-amd64.tar.gz"
      sha256 "baa6c9b8e821d7d4d25c43fa5080d2ddc13852eca3186789d92fa1e5da163d14"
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
