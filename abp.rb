class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.6.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.4/abp-darwin-arm64.tar.gz"
      sha256 "6db103939d3880d4a98c4b45e3b0aeea62aa0aca636bc94bc964b0264023b009"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.4/abp-linux-arm64.tar.gz"
      sha256 "27c1ba5efa7cb2e47616667532968caadaae9814599b5d33caf238cedafb2ec9"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.6.4/abp-linux-amd64.tar.gz"
      sha256 "4f816af88d04c5f5b767c05be52ff21ffbccb9f8f10bd600bf34f2d40f96e664"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
