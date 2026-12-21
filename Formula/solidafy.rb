# Written by solidafy's release workflow on each CLI release. Do not edit by hand.
class Solidafy < Formula
  desc "Manage Solidafy projects: pipelines, dashboards, queries and AI agent setup"
  homepage "https://github.com/solidafy/cli-releases"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.1/solidafy-darwin-arm64"
      sha256 "20d62d77b20dbc774d843e200f8163fc555a6bb103d72a966339b84ec1fa48ca"
    end

    on_intel do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.1/solidafy-darwin-x64"
      sha256 "7ae1a2a0d24e9f5dcba73faf612ca89574847f664bb989549d85c1486bab4bdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.1/solidafy-linux-arm64"
      sha256 "38de8fa71ee033faad0b9852e5a8f7a250970036b437e1cde2fb6ff6d5f3662b"
    end

    on_intel do
      url "https://github.com/solidafy/cli-releases/releases/download/cli-v0.3.1/solidafy-linux-x64"
      sha256 "c3097b5a55deae91947b191fbe76d3efcd594bfa987bb9243929d8e895907783"
    end
  end

  def install
    bin.install Dir["solidafy-*"].fetch(0) => "solidafy"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/solidafy --version").strip
  end
end
