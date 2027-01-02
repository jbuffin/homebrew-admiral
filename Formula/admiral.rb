class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.18.0/admiral-2.18.0-darwin-arm64.tar.gz"
      sha256 "82dfd0179cb308acd4d885e65cdbd6acc58744264a97024334c71a8bf0372b93"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.18.0/admiral-2.18.0-linux-amd64.tar.gz"
      sha256 "a1b30f943f717313814af001636a5dc05b4b03230f98eb00467c91cb6bbf2b0c"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.18.0/admiral-2.18.0-linux-arm64.tar.gz"
      sha256 "b8c572367016ac394066ad7fbf0488c56fc8d8d5273b6096f17aed887817f98b"
    end
  end

  def install
    bin.install "admiral"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  def caveats
    restart = if OS.mac?
      "launchctl kickstart -k gui/$UID/dev.jasonbuffin.admiral"
    else
      "admiral service restart"
    end

    <<~EOS
      Set up your first fleet:
        admiral setup

      Start Admiral at login and keep it running:
        admiral service install

      After `brew upgrade admiral`, restart the running service:
        #{restart}
    EOS
  end

  test do
    assert_match "admiral #{version}", shell_output("#{bin}/admiral --version")
  end
end
