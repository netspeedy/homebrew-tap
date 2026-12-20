class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.60"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.60/s3ctl-darwin-arm64.tar.gz"
      sha256 "3f9c3fd8ad7548371f7fc366c9573cbcb673614630e41c62009d9c0fe2f687a7"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.60/s3ctl-darwin-amd64.tar.gz"
      sha256 "83b63ee5a06c877c78cf23592bd4b5e39330855065ae6b851a4b2be4f703a0b5"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.60/s3ctl-linux-arm64.tar.gz"
      sha256 "2ef514f1ffb3761e96726edd8f340daa5c23f8b9a511d14280b3b9eff974f763"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.60/s3ctl-linux-armv7.tar.gz"
      sha256 "1964336026cc8c7eaa858610d7776b938efefda35316134661c34dddee109dc7"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.60/s3ctl-linux-amd64.tar.gz"
      sha256 "4a502a02e768eaf80c7f5fa854994f273af039085b3470ee5579135ceb9765e7"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
