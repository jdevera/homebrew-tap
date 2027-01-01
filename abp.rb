class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.8.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.0/abp-darwin-arm64.tar.gz"
      sha256 "a76f5298f116b706e3f51208a5c834ffb8976e0822069261beedcba697963cfc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.0/abp-linux-arm64.tar.gz"
      sha256 "211f3d224d608435237a5bb6db4eaabfbb68d4335da4b5185c6833a21ed82c65"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.0/abp-linux-amd64.tar.gz"
      sha256 "c78802d870ca39eb33f41372431f4b9a32eb8638fc026aea877b0434a8d2152f"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
