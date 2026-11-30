class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.4/vintar_0.7.4_macOS-ARM64.tar.gz"
      sha256 "86c122cb736bebd0480025c593ff30f62937ba02bb2932cec179263c872b348e"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.4/vintar_0.7.4_macOS-64bit.tar.gz"
      sha256 "5cc36c178dda7e0250232d973aa218b11e96c1e07022c580ee2b4cd72a49cd04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.4/vintar_0.7.4_Linux-ARM64.tar.gz"
      sha256 "4e4bd4e421401ab2126e0e5ddcc07aca032c32138b38eedf1f6ba055c8055473"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.4/vintar_0.7.4_Linux-64bit.tar.gz"
      sha256 "aa9a24098268d213adff08b352f5cbfa8bd0dae96a2d75bf7aa35e857034690d"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
