class Codebale < Formula
  desc "Pack a codebase into one prompt-ready file"
  homepage "https://github.com/efesozen/codebale"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.1.0/codebale-0.1.0-aarch64-macos.tar.gz"
      sha256 "5a059599361ee88e96b6df8137e7291957226943dea2866a5b6e88e4d1ad3d9c"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.1.0/codebale-0.1.0-x86_64-macos.tar.gz"
      sha256 "db041245f8d07216bded8d94f3e7f004869d61dde205416f51f9a64fc679b1b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.1.0/codebale-0.1.0-aarch64-linux.tar.gz"
      sha256 "7e2ce3bb60c5ddcf933b9b0da3cbf7880cb09fc23377a6dcc349b8fd7bdf9ed4"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.1.0/codebale-0.1.0-x86_64-linux.tar.gz"
      sha256 "53e603d5f8fff5505e225696729219a4f76e39a3b7df380f355cfa62fa7b33e0"
    end
  end

  def install
    bin.install "codebale"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codebale --version")
  end
end
