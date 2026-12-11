class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.0/parlup-darwin-arm64"
      sha256 "105a46a10a63fc7f3f9828994baba74d7457d71730f749127fc76a9b74a1a77f"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.0/parlup-darwin-amd64"
      sha256 "6872249a814028d0cb2276a36fe3b332d8784a80523ce2ba527773c41b72bcc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.0/parlup-linux-arm64"
      sha256 "09211302ec2ab9587c6a929a75f0c6c874a2f0cdaff740a76872ef2140f65e5a"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.0/parlup-linux-amd64"
      sha256 "3e130149f17e818e8e021079f6898f448d1d421d26178e7e39a51a7df2574159"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
