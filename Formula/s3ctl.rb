class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.11.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.0/s3ctl-darwin-arm64.tar.gz"
      sha256 "cc70580fce3527015ade83642d0597895e5ebae9f60ca30ebeeaf79aba95b627"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.0/s3ctl-darwin-amd64.tar.gz"
      sha256 "b9d84077cc95bd206b0d5dee57a94a1d4097e5aa014dc9460cee02369c0b784a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.0/s3ctl-linux-arm64.tar.gz"
      sha256 "15f2bdef0d027b494571adc73d899ef47451f1bf2a41281f7d930bd8e6ba7066"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.0/s3ctl-linux-armv7.tar.gz"
      sha256 "27318026b2c54e7501fbfb5e0b75930717cc4162fee5b7f35dc1fd828f439157"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.0/s3ctl-linux-amd64.tar.gz"
      sha256 "2624c2d4af8fc9270ae93b00a25d81ea83c5b5d6b0726921704df955a6eb22a2"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
