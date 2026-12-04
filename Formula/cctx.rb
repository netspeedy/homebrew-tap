class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.1.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.2/cctx-darwin-arm64.tar.gz"
      sha256 "88c195a1666fa0d6ca73515fdd19eacce6e1c8df38e083e3912e9aa51bb79519"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.2/cctx-darwin-amd64.tar.gz"
      sha256 "3e1aa54a306cf2f5cd4ab587791752d1267d809c14e6bb06c75ec2488d0afa96"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.2/cctx-linux-arm64.tar.gz"
      sha256 "054d615277d041c10b80d5dd1cbffb1e9570688945886c7ee46548e5c1925e6e"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.2/cctx-linux-armv7.tar.gz"
      sha256 "6d47d0f592d45b799742151e0a4ce4a2d5906f8cc203e891cd671bb2a7368a69"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.2/cctx-linux-amd64.tar.gz"
      sha256 "f6d8e4c543fcb763377aef634cf1c69aece409da0efee0caac793095cc0f290a"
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
