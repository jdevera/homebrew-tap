class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.0/abp-darwin-arm64.tar.gz"
      sha256 "fbdf6f404c320edea21eee27ad3d1e1ffb5b02d3e210575076c6bdeac41cfb0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.0/abp-linux-arm64.tar.gz"
      sha256 "adaa63838cb8d412e9560436b4d635d2de6e516d4d9264d78cf78fcbe8447522"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.3.0/abp-linux-amd64.tar.gz"
      sha256 "b02e87f57f76436044ade708bfc78eff9ba40fa2fda393d1cffeffc5c02600eb"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
