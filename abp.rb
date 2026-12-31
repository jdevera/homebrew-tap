class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.5.0/abp-darwin-arm64.tar.gz"
      sha256 "73179d715de068d3cf5713b596aad41c0c9fe8c74d2bbd75e1d294e847ea461c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.5.0/abp-linux-arm64.tar.gz"
      sha256 "79b85118d0512156c8995a44e1ec9c7328813274ea02a70791132164e89ba41d"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.5.0/abp-linux-amd64.tar.gz"
      sha256 "c357b683a30736f5edaaff0bb6ce39b190b4f64c82e84ec3962da108734b48a0"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
