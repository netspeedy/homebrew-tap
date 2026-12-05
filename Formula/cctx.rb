class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.3.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.3.0/cctx-darwin-arm64.tar.gz"
      sha256 "110b404b18cd7793bf51e650040082077b4a58c97f07c1f4b24e8129a7ecfe86"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.3.0/cctx-darwin-amd64.tar.gz"
      sha256 "e4bd028947e45036f88534ade4edb5c5ef2c19d9b6a981142002cf3f6e254f7a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.3.0/cctx-linux-arm64.tar.gz"
      sha256 "a455c07ea9c417b2fb04cbe3bacd184da7e21cec6542e7f259247e4c0548e481"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.3.0/cctx-linux-armv7.tar.gz"
      sha256 "f6a824f2c4374d26b40d4bcd95bdd8ef532d5f1ba6493640c7a612a16919d28e"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.3.0/cctx-linux-amd64.tar.gz"
      sha256 "755fd62881080c436f69ba4a233eea2628f0c7643969421f5ed67d7ce355361f"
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
