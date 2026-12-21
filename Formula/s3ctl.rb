class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.61"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.61/s3ctl-darwin-arm64.tar.gz"
      sha256 "2920a745c92e687921767d68069d5f92c1b0be813ec17fce0592c1b35b57d6a1"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.61/s3ctl-darwin-amd64.tar.gz"
      sha256 "6357eab857fb7693b66bebfdf8e0ac0a45899161a97a29d703f44debe0ac9384"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.61/s3ctl-linux-arm64.tar.gz"
      sha256 "4522d1c4dc6d8f5ab944f5940ae321a9a25b100bb6aa19f8c4108ab4a83c115a"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.61/s3ctl-linux-armv7.tar.gz"
      sha256 "788ac461c0fd8f6199324c3cf03bd08037cb059ee5054f59a374081a733e9cad"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.61/s3ctl-linux-amd64.tar.gz"
      sha256 "afe964be08bcba39c0037fa1f1069f42015cc3d88860b52e9b66d614999fe1a0"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
