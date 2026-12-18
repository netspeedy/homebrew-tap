class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.58"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.58/s3ctl-darwin-arm64.tar.gz"
      sha256 "d40005ef694009e794b6ba61ef3234a11c3db07c6cd4f77d38ffbb943b49944d"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.58/s3ctl-darwin-amd64.tar.gz"
      sha256 "9078282cfbae13296f381c5f9cdc55ea8162b3c4e1435291a0905f5c5bd37873"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.58/s3ctl-linux-arm64.tar.gz"
      sha256 "fde49ea8e5370c7b527cbbe6c288f42c7d11558e068cc115ceff55db5aa57e7a"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.58/s3ctl-linux-armv7.tar.gz"
      sha256 "6e9c641fe5f007c53518ebc9e3ac4cdcdabfd143e9911ed75626c058a9876249"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.58/s3ctl-linux-amd64.tar.gz"
      sha256 "f198162a5fdb1e6dbb01c3db26b5a24320c9cc9026438de125dfde71d264c291"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
