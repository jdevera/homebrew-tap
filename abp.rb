class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.6.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.3/abp-darwin-arm64.tar.gz"
      sha256 "ec5befb7451ac10d2d416b596a3f1622f625ff98a545ec930551b91804d43ad5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.3/abp-linux-arm64.tar.gz"
      sha256 "9b7a565d7b42ff5f8c702963416d379d0a5a8b5f95b6875470b581672243a311"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.3/abp-linux-amd64.tar.gz"
      sha256 "342a26c87e6ec8ea524aafa5f5f6870a49af462babf63e7acf071c07952da138"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
