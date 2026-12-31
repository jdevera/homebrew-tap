class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.6.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.2/abp-darwin-arm64.tar.gz"
      sha256 "43b90ab40c5bed10447d63b5795f9f9f82f30f2d66927b8bc4dd6dbd35328156"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.2/abp-linux-arm64.tar.gz"
      sha256 "50a5ea437bf93ed9278520102d72f240911199f5bcf704d05e5292474699d3c1"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.2/abp-linux-amd64.tar.gz"
      sha256 "bdc131c341d0f13832161ab2ed371fc01c97f24956405312ffc60d92cf356f20"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
