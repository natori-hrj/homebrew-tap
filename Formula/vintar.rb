class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.2/vintar_0.9.2_macOS-ARM64.tar.gz"
      sha256 "fc41b84e43b3a5557c06cbd9835ac04bb2543aaff5b83371c3678a0d33ed671a"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.2/vintar_0.9.2_macOS-64bit.tar.gz"
      sha256 "4f6fbf38942b3ac6ea77127ef874e2347d442fdcec90ed3d8c708260750a50a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.2/vintar_0.9.2_Linux-ARM64.tar.gz"
      sha256 "f25db7ec3dffaccc2dd82b9abc24830cebd8e2dc034c3d072b5426d1d88c3141"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.2/vintar_0.9.2_Linux-64bit.tar.gz"
      sha256 "957baab15bc4c2103a9fd9b08a16ac6324bb7a7931b5d4d7ca56785c36c8cb58"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
