class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.1/abp-darwin-arm64.tar.gz"
      sha256 "fbdd678f43d5d6850b2857458307b3d329861768f37ebd793a80ac27254e51b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.1/abp-linux-arm64.tar.gz"
      sha256 "ce205e34244f1c9439d9373b1e7c5ddc30d2f0e76f659cc7f89cd7c7ca94f17d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.1/abp-linux-amd64.tar.gz"
      sha256 "9c0b3d6640be82ee3fa17389978def73725ad6e9c55f2a4ea6ad81470cde59ce"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
