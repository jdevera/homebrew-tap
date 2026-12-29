class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.2.0/abp-darwin-arm64.tar.gz"
      sha256 "7ad947607e25c3af685bb8ab99665ff90330ad7fee63eca4c78f824b7a9f6fd5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.2.0/abp-linux-arm64.tar.gz"
      sha256 "0c8dd9efbc3fe30b56b09932e418c7c8a47c154440a06da2f4c02776acc816c9"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.2.0/abp-linux-amd64.tar.gz"
      sha256 "4b8067febcdb2ce1ce16fbd680206351e4e15d6b99af8fce45a53eebcc01351f"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
