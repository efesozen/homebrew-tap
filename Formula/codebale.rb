class Codebale < Formula
  desc "Pack a codebase into one prompt-ready file"
  homepage "https://github.com/efesozen/codebale"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.3.0/codebale-0.3.0-aarch64-macos.tar.gz"
      sha256 "691ffed14885060e3d83ad286e41fb7e58a9c4a3d1c5d36db43a58917f7ac9c4"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.3.0/codebale-0.3.0-x86_64-macos.tar.gz"
      sha256 "2c9bc856d95fa2156a13fbffb091dd3a74e9f9c7c8478df17f2d663ee1fbd6d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/efesozen/codebale/releases/download/v0.3.0/codebale-0.3.0-aarch64-linux.tar.gz"
      sha256 "16756e097134b9805bb1f6c017b7468b9990b0ef5f68f02316356e62faf81462"
    end
    on_intel do
      url "https://github.com/efesozen/codebale/releases/download/v0.3.0/codebale-0.3.0-x86_64-linux.tar.gz"
      sha256 "0e05765b8ad35f14bc7cf876c6e218e1aa88b5833ad70d4d39fb74db8731a2f2"
    end
  end

  def install
    bin.install "codebale"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codebale --version")
  end
end
