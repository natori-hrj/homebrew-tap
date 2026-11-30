class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  version "0.7.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.3/vintar_0.7.3_macOS-ARM64.tar.gz"
      sha256 "1d25d1c0bd623cd704e5abfbbb5ed7b2da81c8674d213e5bf52d9aba509e6747"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.3/vintar_0.7.3_macOS-64bit.tar.gz"
      sha256 "6a001c081ff40a1f54cdce4256c79b290249dbb27ff8a0a41303e4ed182633c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.3/vintar_0.7.3_Linux-ARM64.tar.gz"
      sha256 "82635328411ee9938ca947052184cef316715c4cb1b9f2b68e317c5195026434"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.7.3/vintar_0.7.3_Linux-64bit.tar.gz"
      sha256 "e1ebdfa11d999d96c7dc69479644a11abe5f0e17863dbadce717dc4e229374f2"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
