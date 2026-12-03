class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.51"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.51/s3ctl-darwin-arm64.tar.gz"
      sha256 "555783228165dc0bae34961519bb6c5df0b5f73c62c326bab805c29ae1e226a2"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.51/s3ctl-darwin-amd64.tar.gz"
      sha256 "2aa1d01e43bd828582944e2e78af04f97af2f10d3d2ed229707e533c9b27f5a2"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.51/s3ctl-linux-arm64.tar.gz"
      sha256 "f2663bc948728f242035413b8d6269a6b1a6c0ef5a9ef0aa3867f3930acde820"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.51/s3ctl-linux-armv7.tar.gz"
      sha256 "ad3044d9dcb4879dc6ca33fedc3cee32357ead5e101009bb2f32d2836b8db9c9"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.51/s3ctl-linux-amd64.tar.gz"
      sha256 "514b0f228f49ab46a4cd8c9d9e8d6f36af569d01e9e68b16a18f526cce28b74a"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
