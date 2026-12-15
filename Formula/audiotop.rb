class Audiotop < Formula
  desc "Terminal audio analyzer and visualizer"
  homepage "https://github.com/aroum/audiotop"
  version "26.12.15"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.15/audiotop-aarch64-apple-darwin.tar.gz"
      sha256 "12f765b5f26cd36ec5d9a970d920876faca8cf4e558545c114e5208350b93ff2"
    elsif Hardware::CPU.intel?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.15/audiotop-x86_64-apple-darwin.tar.gz"
      sha256 "6e85bb5145342782d680814ffe22a3f4a23c8234b69e0bfb65845122a2939c65"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.15/audiotop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29ca2ce44a62325bc6dae0b9b6a971c30f89d95e20ef0aaf415b5305d60f45a8"
    elsif Hardware::CPU.intel?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.15/audiotop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36d05a4ce2f4286e569896c2ffbe5ae528055110dd8f576f95fd74b9ff1a81b2"
    end
  end

  on_linux do
    depends_on "alsa-lib"
  end

  def install
    bin.install "audiotop"
  end

  test do
    assert_equal "audiotop v26.12.15", shell_output("#{bin}/audiotop --version").strip
  end
end
