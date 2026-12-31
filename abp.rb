class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.4.0/abp-darwin-arm64.tar.gz"
      sha256 "b1b001277b7b8592a9794ac1f04321a2f5beb50d0a3953100e24b2b2ae649507"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.4.0/abp-linux-arm64.tar.gz"
      sha256 "f57b0221cb87e7a7dbb1a78c1801f5315347f6f5dfe7730fcbc12aeda973e78a"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.4.0/abp-linux-amd64.tar.gz"
      sha256 "953376201327435e781e9b12ffac632581e3eaec4a13af62c99a4e4b4ff94d41"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
