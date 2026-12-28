class Abp < Formula
  desc "Convert and manage audiobooks with abp"
  homepage "https://github.com/jdevera/audiobook-pipeline"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.1/abp-darwin-arm64.tar.gz"
      sha256 "873515e649e4adf529e1db213ef8d88db2bf7f4e94ceb8429be220e132dce490"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.1/abp-linux-arm64.tar.gz"
      sha256 "1d7ed6cfd3687ee860aa2fb1ab0f28c3c7f5351949f6e7234df3be19ebe10cdb"
    elsif Hardware::CPU.intel?
      url "https://github.com/jdevera/audiobook-pipeline/releases/download/v0.1.1/abp-linux-amd64.tar.gz"
      sha256 "f183f6ddabb0ce331394f3c8843449f7fb88776e6150e7546984ada4f5aa5263"
    end
  end

  def install
    bin.install "abp"
  end

  test do
    system bin/"abp", "context", "ls"
  end
end
