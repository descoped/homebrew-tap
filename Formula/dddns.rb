# typed: false
# frozen_string_literal: true

# To update the version and the checksums: make update-dddns VERSION=vX.Y.Z
class Dddns < Formula
  desc "Lightweight Dynamic DNS client with multi-provider support"
  homepage "https://github.com/descoped/dddns"
  version "0.3.3"
  license "MIT"

  if Hardware::CPU.intel?
    url "https://github.com/descoped/dddns/releases/download/v0.3.3/dddns_Darwin_x86_64.tar.gz"
    sha256 "c9e09623110551db0bc149089bb8a65ae39c75936feade98df2d3ba3bd0503c0"

    def install
      bin.install "dddns"
    end
  end

  if Hardware::CPU.arm?
    url "https://github.com/descoped/dddns/releases/download/v0.3.3/dddns_Darwin_arm64.tar.gz"
    sha256 "b0f1af4540b3670d86c915efbe286eb5b285e0e44857bfe445c37a26b6e208ba"

    def install
      bin.install "dddns"
    end
  end

  test do
    system "#{bin}/dddns", "--version"
  end

  def caveats
    <<~EOS
      To get started with dddns:
        1. Create configuration: dddns config init
        2. Edit configuration: vi ~/.dddns/config.yaml
        3. Test: dddns update --dry-run

      For automatic updates via cron:
        */30 * * * * /usr/local/bin/dddns update >> /var/log/dddns.log 2>&1
    EOS
  end
end
