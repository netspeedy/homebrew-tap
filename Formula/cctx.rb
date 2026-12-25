class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.5.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.5.0/cctx-darwin-arm64.tar.gz"
      sha256 "d00f91cc17dd62f7f2db03256a4cea5b6076b5286cd53c1227524bb919ae87cf"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.5.0/cctx-darwin-amd64.tar.gz"
      sha256 "a84b5bf01796b1072d56b497f4fa34716d5eeefd0e422c4551a01ad34af458d5"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.5.0/cctx-linux-arm64.tar.gz"
      sha256 "d05b0b842aab488752366c14ce14449870a05349118242735fb7367bce7cbdc1"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.5.0/cctx-linux-armv7.tar.gz"
      sha256 "951be0937ca1ad72b5ef5e0a0b74282cfa826b694b8612347fc5f851e2d5f8f4"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.5.0/cctx-linux-amd64.tar.gz"
      sha256 "53a829ee8bc7334b946d89a306798ebe852bc2ac4297d29800a524bbacb96423"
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
