# Written by solidafy's release workflow on each CLI release. Do not edit by hand.
class Solidafy < Formula
  desc "Manage Solidafy projects: pipelines, dashboards, queries and AI agent setup"
  homepage "https://github.com/solidafy/cli-releases"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.0/solidafy-darwin-arm64"
      sha256 "66a928a1b0c48ce19c1c5d6d94c65e8f8148099c96b430ef0e1441011c1f72c8"
    end

    on_intel do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.0/solidafy-darwin-x64"
      sha256 "4df0d0532c9099fa47b401a291819d9bed1e7f93bb81af6558e9c9ff518a491d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.0/solidafy-linux-arm64"
      sha256 "4c167d5f5f1c8a88a2d23f85efc5803bfbc7266dc080459e8bdce1fb2bb22134"
    end

    on_intel do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.0/solidafy-linux-x64"
      sha256 "9b29bfeceec11f2cca5bd73aaa9ad5129033bb9ae756d2b9b170a8aee0c890c3"
    end
  end

  def install
    bin.install Dir["solidafy-*"].fetch(0) => "solidafy"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/solidafy --version").strip
  end
end
