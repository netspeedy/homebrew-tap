class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.11.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.1/s3ctl-darwin-arm64.tar.gz"
      sha256 "429ec7fcdd41cffc351da14253765f816cd1d159ea5b70cc2839af4a68c560cc"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.1/s3ctl-darwin-amd64.tar.gz"
      sha256 "dda0ab46c7241b10142ebd6645f393aeb5c4ed7c6bed0617e198595d35275fd5"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.1/s3ctl-linux-arm64.tar.gz"
      sha256 "3eb74f3fa545ed78d815ffd99b1e8cfe360d2dd214cdc325c5550c34f918767e"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.1/s3ctl-linux-armv7.tar.gz"
      sha256 "0622944d51ffd07fdc4981bd27cb050eeb242c9daecb22dec912483f4acb237e"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.1/s3ctl-linux-amd64.tar.gz"
      sha256 "fd3fc873e517b017e4116ef4a60ab998d289eab5a37e24ddc2ecb9b916510dd4"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
