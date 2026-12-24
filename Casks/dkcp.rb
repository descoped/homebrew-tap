# To update: make update-dkcp VERSION=vX.Y.Z
cask "dkcp" do
  version "0.1.0"

  on_macos do
    sha256 "278b0f00a7b1c985d443c1fa6aa8d6bf53b0ee1c8653a7bf99cbc9a741f9e37f"

    url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_darwin_arm64.tar.gz"

    depends_on arch: :arm64
  end
  on_linux do
    on_arm do
      sha256 "e4bacb41f67f3e443bdf8a6e4a2f7d11b9c5379e592bd2be1955d3637a3d8ea0"
      url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "04bfec4d55ae1f922f757bf9818ab4d655a7e57ba7839c4b57047463adcea280"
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
