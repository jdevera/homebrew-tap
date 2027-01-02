class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.8.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.1/abp-darwin-arm64.tar.gz"
      sha256 "5ad3e59fd11abbca1b0c972ec3cbed193d5d28c525eea3960d8903c44ad5e5f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.1/abp-linux-arm64.tar.gz"
      sha256 "ab3e56c00b4d11c759dcff56390836ee8bbf448c268a6f9cb18514f9d88ba51e"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.8.1/abp-linux-amd64.tar.gz"
      sha256 "2ea5164495e10555a0025ee778aabe8c44e799f70949bafbedee98ee6c31776a"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
