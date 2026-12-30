class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.3.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.2/abp-darwin-arm64.tar.gz"
      sha256 "f1cdc7d2fb15447c254dd1aacbab9f5be8d55125fb9a495c7a46859a1a7714ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.2/abp-linux-arm64.tar.gz"
      sha256 "b16b033f53589e16efd0d4a52227e4541d1e7fb5e8bd55071e6d6c0748e709cf"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.2/abp-linux-amd64.tar.gz"
      sha256 "8296c37ac3768c0d6873b2d9c5d3e01758517914621d037c7f4329f7153e2408"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
