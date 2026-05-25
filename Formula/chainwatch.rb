class Chainwatch < Formula
  desc "Supply chain threat scanner for developer machines"
  homepage "https://github.com/zainguard/chainwatch"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zainguard/chainwatch/releases/download/v0.1.0/chainwatch_0.1.0_darwin_arm64.tar.gz"
      sha256 "db5a94a437e993b44506cf0f989575f53ca6088839b1c0ebd02434165c51f9c8"
    end
    on_intel do
      url "https://github.com/zainguard/chainwatch/releases/download/v0.1.0/chainwatch_0.1.0_darwin_amd64.tar.gz"
      sha256 "841ad88732922607c06f86403210dfe00e2be741f060d45b99bec277fbdb8da6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zainguard/chainwatch/releases/download/v0.1.0/chainwatch_0.1.0_linux_arm64.tar.gz"
      sha256 "c1836bfcff7c16f6bb8c4c13d4459e8a3721fd6f9311d6bcc107f758d3ff360f"
    end
    on_intel do
      url "https://github.com/zainguard/chainwatch/releases/download/v0.1.0/chainwatch_0.1.0_linux_amd64.tar.gz"
      sha256 "159e6c4737e289ccc3059aa13fb0d3e121d14d4f8e2f6a630b1bcb381008c115"
    end
  end

  def install
    bin.install "chainwatch"
  end

  test do
    system "#{bin}/chainwatch", "--version"
  end
end
