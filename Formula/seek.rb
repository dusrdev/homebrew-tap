class Seek < Formula
  desc "Fast filesystem path searcher"
  homepage "https://github.com/dusrdev/Seek"
  version "2.0.0"
  license "MIT"

  depends_on macos: :sonoma

  on_arm do
    url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-osx-arm64.zip"
    sha256 "8742f3705de2b3953d8051c9b98d8738814b41a355cbbe45a55bf1f91e49fb31"
  end

  on_intel do
    url "https://github.com/dusrdev/Seek/releases/download/2.0.0/seek-osx-x64.zip"
    sha256 "f266b776f8e4b11fe38360eea1d6759e18fd3faaafed155ede124a02843ade29"
  end

  def install
    bin.install "Seek" => "seek"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/seek --version").strip
  end
end
