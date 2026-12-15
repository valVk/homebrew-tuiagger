class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.1.1/tuiagger_darwin_arm64.tar.gz"
      sha256 "4656180daab5b08fdf5e0dca2381401efe451a5268ad71124b2952e02395ba61"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.1.1/tuiagger_darwin_amd64.tar.gz"
      sha256 "59124e042462c507eea0b4182176e08cfdab1b06ef6caabb658449d100beaf17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.1.1/tuiagger_linux_amd64.tar.gz"
      sha256 "eb0e5b064360da5a3047dc91d3ae4d1aa28ecbf83fe16dfecdfd43b58e03690d"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.1.1/tuiagger_linux_arm64.tar.gz"
      sha256 "b19e36bbc91a49bafb50d6e16e55c93f7f71b4c1c6178ff9f29c40837a625cb6"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
