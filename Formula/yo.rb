class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.20"
  license "MIT"

  depends_on "jq"

  # update-formula.yml sets each sha256 on the line after its url.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "abb2ce220338fc37293e0d18f033dd9ef36cb84ca53b23c5712ba3a708b55bb9"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "59f95b03fc5fd08135d65bb99476d76582b81f6be30c7d4efacc44486e589626"
    end
  end

  on_linux do
    # yo's only runner on Linux.
    depends_on "tmux"

    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_arm64.tar.gz"
      sha256 "559133d2b691a106a3e0409cca266718aacf21cf033fc67cd92f2ce2535e4ca3"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_amd64.tar.gz"
      sha256 "00128a0fe4c2347479d16753e52e58da07d2fa7ca526944890c1d0b818efc6b2"
    end
  end

  def install
    bin.install "yo"
    # The menu bar app (`yo app`), in the macOS tarballs from the release
    # after 0.2.17. yo looks for it beside its own binary in the Cellar.
    bin.install "yo.app" if OS.mac? && File.exist?("yo.app")
  end

  def caveats
    <<~EOS
      Run `yo setup` to install yo's skills, settings layer and statusline
      (and, once, a starting config). Run it again after upgrading.

      On macOS, `yo app` opens the menu bar app. After upgrading, quit it
      (its menu bar item's menu) and run `yo app` again.
    EOS
  end

  test do
    assert_match "yo #{version}", shell_output("#{bin}/yo --version")
  end
end
