class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.1/knowns-darwin-arm64.tar.gz"
      sha256 "8386c277ff8335e3ade0020270376e0b09995fb79536ef06132aa80ea2d1f7ac"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.1/knowns-darwin-x64.tar.gz"
      sha256 "74d91bb83ac376789df4ffbb374915fcffe56c07c5ba7b02a45b7d48cca5e9d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.1/knowns-linux-x64.tar.gz"
      sha256 "6a326fa8022dcfb1ee9f852f8abeaccce44fa12c92a110907eca92d06b66dfd6"
    end
  end

  def install
    # The archive's  is the engine and  the launcher (layout.json);
    # installed, the launcher is  and the engine sits beside it as knowns-engine.
    bin.install "knowns" => "knowns-engine"
    bin.install "knowns.launcher" => "knowns"
    bin.install_symlink "knowns" => "kn"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/knowns --version")
  end
end
