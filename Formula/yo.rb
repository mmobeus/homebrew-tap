class Yo < Formula
  desc "Start, find and tear down coding sessions, each on its own git worktree"
  homepage "https://github.com/mmobeus/yo"
  version "0.2.18"
  license "MIT"

  depends_on "jq"

  # update-formula.yml sets each sha256 on the line after its url.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_arm64.tar.gz"
      sha256 "89a027015295f020ef4f86bb2bb69e90445fefef22a48bed833a30c0a095bcd2"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-darwin_amd64.tar.gz"
      sha256 "426c7d88e640788321aab31927a6294d71679b56dab13a177d1b5685501ff890"
    end
  end

  on_linux do
    # yo's only runner on Linux.
    depends_on "tmux"

    if Hardware::CPU.arm?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_arm64.tar.gz"
      sha256 "232073cbad84fa7f7ed1ee1d4b4deb0fb83df999235d9d708d523148feb93448"
    elsif Hardware::CPU.intel?
      url "https://github.com/mmobeus/yo/releases/download/v#{version}/yo-linux_amd64.tar.gz"
      sha256 "4be1b33636f638c82cc71f3974c425f8f5ce83813c9bc0f5c9b7c9af880b828d"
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
