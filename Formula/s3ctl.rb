class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.9.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.9.0/s3ctl-darwin-arm64.tar.gz"
      sha256 "8a60d9e1ce3d8c0d581e5c711ec2e6a304ae42ccd846b87149bea08c3a7dd257"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.9.0/s3ctl-darwin-amd64.tar.gz"
      sha256 "5313a90416fab8a94b628ccc16127326e3de66ba33e0d0fcd9f0d914a2416c35"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.9.0/s3ctl-linux-arm64.tar.gz"
      sha256 "f70d5e525ef8327864f80b049ecdcb2066d6c3372683fb9bb3fd466890c60b64"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.9.0/s3ctl-linux-armv7.tar.gz"
      sha256 "3acb19eda22410f122519a704681b6ce80b430e1af7d9beee07f84540fe71b73"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.9.0/s3ctl-linux-amd64.tar.gz"
      sha256 "a3f2e9ccca06dd9ddef6888a58346acfd6fc0a777f2cec4eb41b98e596aa6070"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
