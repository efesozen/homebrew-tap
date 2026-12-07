class Codebale < Formula
  desc "Pack a codebase into one prompt-ready file"
  homepage "https://github.com/efesozen/codebale"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.2.0/codebale-0.2.0-aarch64-macos.tar.gz"
      sha256 "7ac9ae1abc12438a66cf3bb3803fc9899dd54305aacc84eb35e7e21269b98e5f"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.2.0/codebale-0.2.0-x86_64-macos.tar.gz"
      sha256 "757b357e5f0e3174924130b3b2543f0ff841f6eaed93c938c4fa654a107e9865"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.2.0/codebale-0.2.0-aarch64-linux.tar.gz"
      sha256 "c4cdf26d8113caf75c1ef091cc6ddb9e1fd90ec31f8b0aa1daf3b34b8ad85047"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.2.0/codebale-0.2.0-x86_64-linux.tar.gz"
      sha256 "33f1843391c2866195b07f6ae10e25a9fce3402151071bce5eb2b459de87d005"
    end
  end

  def install
    bin.install "codebale"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codebale --version")
  end
end
