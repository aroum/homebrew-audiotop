class Audiotop < Formula
  desc "Terminal audio analyzer and visualizer"
  homepage "https://github.com/aroum/audiotop"
  version "26.12.16"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.16/audiotop-aarch64-apple-darwin.tar.gz"
      sha256 "3220e0135602f7e08d336ed8abd4fa8cd4ccec58f428c2748d83d914737a62b2"
    elsif Hardware::CPU.intel?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.16/audiotop-x86_64-apple-darwin.tar.gz"
      sha256 "553445f117843356550a8fe707029995581fa9a1d938b13ab75d925b728c0878"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.16/audiotop-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "718b194cb793a022daca00ccdcd121a73fb01c0e01bc39d4e38dc90d061b15a5"
    elsif Hardware::CPU.intel?
      url "https://github.com/aroum/audiotop/releases/download/v26.12.16/audiotop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64bf8bd7a526552d1c7781e7a7a32acf715a6d5a4532d737e34c78eed12a4b98"
    end
  end

  on_linux do
    depends_on "alsa-lib"
  end

  def install
    bin.install "audiotop"
  end

  test do
    assert_equal "audiotop v26.12.16", shell_output("#{bin}/audiotop --version").strip
  end
end
