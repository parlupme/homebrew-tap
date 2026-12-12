class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.4/parlup-darwin-arm64"
      sha256 "1500eead1a56a19c32ee91897f3428c0f07379d010d3ad44ad41e64317ecca75"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.4/parlup-darwin-amd64"
      sha256 "2fe5e21a39e2bfe41ac4ce44e3f1c07399ce888f9c53d643c9f0efe9a8d087ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.4/parlup-linux-arm64"
      sha256 "e705a040394c877e96b2851a58acb5a5a39a42484b727e95512dc26fd79b8df4"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.4/parlup-linux-amd64"
      sha256 "bdf6b076cb8d9b21fb5248a19139d52408b30fe465cec7bab89814a884b2238a"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
