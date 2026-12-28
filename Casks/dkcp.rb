# To update: make update-dkcp VERSION=vX.Y.Z
cask "dkcp" do
  version "0.1.1"

  on_macos do
    sha256 "e8a305a7a9d7d4db1739be77eed0b8afa92cea0d55779905dd1a0c5458373c05"

    url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_darwin_arm64.tar.gz"

    depends_on arch: :arm64
  end
  on_linux do
    on_arm do
      sha256 "c6f25d9810ad9ff2b09da53dd3ab6e23862772f0445a5e225bcedbad372d386b"
      url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ae486280a6b2615b783df06607d491def9a329babdd33136b6ee4fd6576cf4e0"
      url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_linux_amd64.tar.gz"
    end
  end

  name "dkcp"
  desc "Tools for Knowledge Context Protocol manifests"
  homepage "https://github.com/descoped/dkcp"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "dkcp"

  zap :not_required
end
