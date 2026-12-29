# Written by scripts/release.sh in https://github.com/hsousa/montra: change it there.
class Montra < Formula
  desc "Turns an app into store screenshots"
  homepage "https://github.com/hsousa/montra"
  url "https://github.com/hsousa/montra/releases/download/0.13.0/montra-0.13.0-macos-arm64.zip"
  sha256 "79ade4e0693547843ebdc1b2a07160c083189e52e4de57c7517ebb83a7fd44c9"
  # MIT, but not the device frames and the 3D models: see the README.
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    # montra finds its frames and models next to bin.
    prefix.install "bin", "share"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/montra --version").strip
  end
end
