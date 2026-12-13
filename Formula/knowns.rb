class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.5/knowns-darwin-arm64.tar.gz"
      sha256 "69bb4828821284ca973be05db637962076bdd7259f09b8e560b4b2add6e3da61"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.5/knowns-darwin-x64.tar.gz"
      sha256 "6eb103b036d481385bef1678c373558d12a8a2ee1b7ab7a14c85cf555abeb2ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.5/knowns-linux-x64.tar.gz"
      sha256 "c9c6349b6e856dd5dae1e5eb64fc1af0b32faeaaafd5d5c603cd04299f8520eb"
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
