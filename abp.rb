class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.6.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.1/abp-darwin-arm64.tar.gz"
      sha256 "dfafcd479590420c98ec6e529a111835e686ce33e6a326eb8cce19b08caf3cdb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.1/abp-linux-arm64.tar.gz"
      sha256 "2c22754e2c892e2161b9ee4c75c728425a57ce554edb9f69829ae6a62dff9192"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.1/abp-linux-amd64.tar.gz"
      sha256 "c96e467631a91c2d9c67df469c63f9595968e826e0c1a98772edd77ddf60fef3"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
