class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.2/knowns-darwin-arm64.tar.gz"
      sha256 "77ce4f055106b0e4f6eaca7a7c0aec9b6544adfbd6aed1c0747abbb834b571ce"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.2/knowns-darwin-x64.tar.gz"
      sha256 "1dc4b25b757a07c80d8fb9a74a1e72720758c01673f5b156edf98e984b45c776"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.2/knowns-linux-x64.tar.gz"
      sha256 "629204fa4f0664dcbf54092be75721ef2ae33bbbbe2a69e459e6c0f614198f16"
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
