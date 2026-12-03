class Vintar < Formula
  desc "Local OpenAPI inventory and reviewed security verification CLI"
  homepage "https://github.com/natori-hrj/vintar"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.8.0/vintar_0.8.0_macOS-ARM64.tar.gz"
      sha256 "a5ad366c4ccce350fad850fa2fd31d9028ded755da380d8fc60c083bd2ad40c6"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.8.0/vintar_0.8.0_macOS-64bit.tar.gz"
      sha256 "d241fb4b6a5d5f2eeb1cdb99b354d82ddca69ceb836f9ddfbdcde86323bdf0d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/natori-hrj/vintar/releases/download/v0.8.0/vintar_0.8.0_Linux-ARM64.tar.gz"
      sha256 "b7ec48e5ee4d0ee8280e657b26bdfb2f4b4e9cb2fbe52d6e92e64ec8104f218e"
    else
      url "https://github.com/natori-hrj/vintar/releases/download/v0.8.0/vintar_0.8.0_Linux-64bit.tar.gz"
      sha256 "64e7c7778897d6bb562cbfbea28315bba73593ccb98fefaf3637d71e0e7a45a4"
    end
  end

  def install
    bin.install "vintar"
  end

  test do
    assert_equal "Vintar v#{version}", shell_output("#{bin}/vintar version").strip
  end
end
