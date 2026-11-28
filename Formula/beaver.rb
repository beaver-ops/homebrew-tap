# Updated by .github/workflows/update.yml (scripts/formula.sh) from each release of beaver-ops/beaver-cli.
class Beaver < Formula
  desc "Open the databases you were granted in Beaver Ops with one command"
  homepage "https://github.com/beaver-ops/beaver-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.2.0/beaver-darwin-arm64.tar.gz"
      sha256 "602047430d9b52a6df8c678bcb09609e022b3a30c5c410324695b9d350166f1e"
    end
    on_intel do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.2.0/beaver-darwin-x64.tar.gz"
      sha256 "ccbac60a1cf7fa5f7b98a24e43be62e7fc15e6ac6c5c23b21e1a3008323dcb73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.2.0/beaver-linux-arm64.tar.gz"
      sha256 "9d77d306a2e3a725d07bdb58849f10e34c53d605a019d2ecbd8316c2fa201a8a"
    end
    on_intel do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.2.0/beaver-linux-x64.tar.gz"
      sha256 "dc761b9d907ec2a5593eb8c45a03634118db61abef42496b061cb98c63f4d0a9"
    end
  end

  def install
    bin.install "beaver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beaver --version")
  end
end
