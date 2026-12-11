class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.55"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.55/s3ctl-darwin-arm64.tar.gz"
      sha256 "3a4866466a53ca8c84e393d2954d7a7bbc20290f320c375dfb77c48dbf92e65c"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.55/s3ctl-darwin-amd64.tar.gz"
      sha256 "f1e806bb9efe7018d322b5615f89a3d527545b31b887bca2be7b701f5b0a5834"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.55/s3ctl-linux-arm64.tar.gz"
      sha256 "9044cbbec1c8f36df44f664b446d8da0899dd70a4c8ef33e1d1f5bfe9f10d659"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.55/s3ctl-linux-armv7.tar.gz"
      sha256 "08d30e3d61f12a49fb655f2a8024a79a116abb4447fbd1c35768715b2f6f4527"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.55/s3ctl-linux-amd64.tar.gz"
      sha256 "068ef8d63fd1b2c53fbfc96a76a1f659f26484cd422b36df8acec8b5c2f6f2d4"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
