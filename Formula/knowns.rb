class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.36.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.36.2/knowns-darwin-arm64.tar.gz"
      sha256 "c9658dbacb0bfad5a939d8bf48cca75b89022cec969d336fed2ad169f716a4d8"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.36.2/knowns-darwin-x64.tar.gz"
      sha256 "7559e0e5e7bc81ace3f10e9c82704ac1e4cc31bfd6e74b60b2d0e91e512d051b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.36.2/knowns-linux-x64.tar.gz"
      sha256 "0b126c1722f97581e518b38ac209deaafe202f9149b53b062856453a6129e19c"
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
