class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.2/abp-darwin-arm64.tar.gz"
      sha256 "f53cfe57e7b44d6226fde737cf98710a74936c3ba371314760047065fa44313d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.2/abp-linux-arm64.tar.gz"
      sha256 "fceee51fcd4b0b8404c9009b647f468b1da58bb377ab23fa797f6f375faf652b"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.2/abp-linux-amd64.tar.gz"
      sha256 "aa3f26088442a6d9e5f4571947283953f14e4d61b414c809ef8fbbc2a21204c6"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
