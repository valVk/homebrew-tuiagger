class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.2/tuiagger_darwin_arm64.tar.gz"
      sha256 "2e45d65d37e8f4764556ebd00e7da294c67b196a9587ea43436e886eb4825108"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.2/tuiagger_darwin_amd64.tar.gz"
      sha256 "883cca532c9df3dab9508cdd1163e958a85edbd1efc07f459d0d628b979c31ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.2/tuiagger_linux_amd64.tar.gz"
      sha256 "8906c36d7372812cb790c11f128566e7558254328d50236602f7722d0c8d896c"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.2/tuiagger_linux_arm64.tar.gz"
      sha256 "b4c894c4848eea586012d0cccd6a6375195db8494b954ce8b6e8b598457f722d"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
