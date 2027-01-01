class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.6.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.5/abp-darwin-arm64.tar.gz"
      sha256 "b35a5fa833aaa23f696dcfad0c41728a7a8bd44a63c1f342fecbb82a88b13018"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.5/abp-linux-arm64.tar.gz"
      sha256 "63ccf2bd8aee7aa2270b72e54f47bb8d80b62e99ab406c9b4ac7234591904683"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.5/abp-linux-amd64.tar.gz"
      sha256 "af650850a4f5e7474d6b4099e5080fad94922700ce115da58dd9e9033a671b51"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
