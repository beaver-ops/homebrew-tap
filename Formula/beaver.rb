# Updated by .github/workflows/update.yml (scripts/formula.sh) from each release of beaver-ops/beaver-cli.
class Beaver < Formula
  desc "Open the databases you were granted in Beaver Ops with one command"
  homepage "https://github.com/beaver-ops/beaver-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.3.0/beaver-darwin-arm64.tar.gz"
      sha256 "864fac08a53d6186aac12d90bd73e69fb1d1d8d7d125d8c12093a5d61cc0b9ef"
    end
    on_intel do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.3.0/beaver-darwin-x64.tar.gz"
      sha256 "0546cd712fce5da4f192a28e8fcd5d43a4fdfd866640268c9dc2e74f7dbf63d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.3.0/beaver-linux-arm64.tar.gz"
      sha256 "e1fd2accf10e92db4c13a008933401f89aac7edd4ecedbc2e052f486fb3e11de"
    end
    on_intel do
      url "https://github.com/beaver-ops/beaver-cli/releases/download/v1.3.0/beaver-linux-x64.tar.gz"
      sha256 "53c20b770210e0d4b2b7e77d3143d46f5da31ba2c7dfe59d8f668def8782784f"
    end
  end

  def install
    bin.install "beaver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beaver --version")
  end
end
