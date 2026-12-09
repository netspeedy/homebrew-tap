class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.54"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.54/s3ctl-darwin-arm64.tar.gz"
      sha256 "59143dc9e39aa57a57019f219ad5ea685dbc3ba1daab116f77946e1b615c2e40"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.54/s3ctl-darwin-amd64.tar.gz"
      sha256 "da149fbdf4a390f01eb4acb5408a42c541f23faafc8f4b171b830347607e92b3"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.54/s3ctl-linux-arm64.tar.gz"
      sha256 "01d2079fdd510d2bc0e1b3d399d40c3111b99b200f54516553ecf7ddaa74ae7e"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.54/s3ctl-linux-armv7.tar.gz"
      sha256 "53e16e343a710b995f9570469c40c22720427dc150b19bb62502ab9ef0cbc1df"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.54/s3ctl-linux-amd64.tar.gz"
      sha256 "4e8ae2c09d9532d435887f2341891c4be63c6815fc18937d5975a950ed2ac02e"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
