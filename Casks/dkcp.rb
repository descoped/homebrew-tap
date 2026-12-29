# To update: make update-dkcp VERSION=vX.Y.Z
cask "dkcp" do
  version "0.2.0"

  on_macos do
    sha256 "7367acd7d2bdd82ddc9c66e567d599a66e67ab0711d55057b153913c633bd587"

    url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_darwin_arm64.tar.gz"

    depends_on arch: :arm64
  end
  on_linux do
    on_arm do
      sha256 "a1a7dad9d0807995c5b293f3539e081205eb5dd4ea4b7a3df2762d45171ef55b"
      url "https://github.com/descoped/dkcp/releases/download/v#{version}/dkcp_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "1fa9792a8100e679c1c4fad4404f878c3e67126e018c9a6a17d2887387de01e3"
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
