class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.7.0/abp-darwin-arm64.tar.gz"
      sha256 "fcde8c15c12f9870b87e23122d46e73f98dae50f240c9c2ad77f570ebf49691a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.7.0/abp-linux-arm64.tar.gz"
      sha256 "ab0bf664930147b31c53025d6286f7b54a57788bc7457cd47bb72e06a2752dea"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.7.0/abp-linux-amd64.tar.gz"
      sha256 "7e540b633906bbbb3650145403aebece4e50ae1b8948c98610fde5a69a32b441"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
