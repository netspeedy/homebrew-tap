class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.1.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.0/cctx-darwin-arm64.tar.gz"
      sha256 "91e019741587ecc8655634a2fb4db8ad0963c357c1ded8bd13f4771ccd89f25a"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.0/cctx-darwin-amd64.tar.gz"
      sha256 "9ece15845d0ce0fb9446272bec2ada3ffb53327c07e4e371d06ee2c907fad122"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.0/cctx-linux-arm64.tar.gz"
      sha256 "6a34bca088b14203bb6946d9be10f609a57ca85a1875499803d46eaea01d6a03"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.0/cctx-linux-armv7.tar.gz"
      sha256 "b06690cc7f89aee5401104cfc15567885e7af21857075b7791c8235eaeaefed4"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.1.0/cctx-linux-amd64.tar.gz"
      sha256 "665ec0bbc5f8a6bb8192024e370460cd72c1aa45090715e1ec2ff42fdefdb1ea"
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
