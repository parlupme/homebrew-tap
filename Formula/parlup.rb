class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.6.1/parlup-darwin-arm64"
      sha256 "9e4d2ac89f370d83ca2bb6f9feeaf9a4b1d66d69eb95b10645ce97fc094a41f8"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.6.1/parlup-darwin-amd64"
      sha256 "e33f308c742b0477cf7227d371a3c5a795cab9f9357d975ecb8afe1f826a8494"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.6.1/parlup-linux-arm64"
      sha256 "e1b0a25bd934b2a1aa5515e09b95a03e0993525d31960e3ac62c6ad0e9d134cc"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.6.1/parlup-linux-amd64"
      sha256 "bd8935b75622247d8895b56e64630616eaf8a8cbf716da235f652fdc3552e316"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
