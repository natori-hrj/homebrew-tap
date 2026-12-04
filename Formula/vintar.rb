class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.0/vintar_0.9.0_macOS-ARM64.tar.gz"
      sha256 "53cbd599ee767aa9e3e740539504349cc49e822374867b8db3e3c4f170f9afdd"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.0/vintar_0.9.0_macOS-64bit.tar.gz"
      sha256 "d0087a6c405e90172f78946fd6e6539dd8e8baeaeb463f2f4b74d949552d2d1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.0/vintar_0.9.0_Linux-ARM64.tar.gz"
      sha256 "99b27fd3beb6def6fed2740e1d85de4c8bfaf4d5523993c367c0023cb75208e0"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.9.0/vintar_0.9.0_Linux-64bit.tar.gz"
      sha256 "d5d1a555c1a6b2f23fa5f4c019d75d5f0990194eca34dacc9c1f8d9bd484dbd9"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
