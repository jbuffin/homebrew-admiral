class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.14.0/admiral-2.14.0-darwin-arm64.tar.gz"
      sha256 "20c82a9ee812c1400b12682fd2f5929bce4b53accb77259fc2d04adb2056672a"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.14.0/admiral-2.14.0-linux-amd64.tar.gz"
      sha256 "8740bbcdfbcbf9eb5a60120a0de2c64f5df11820be200e703b829f4a79f7cd08"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.14.0/admiral-2.14.0-linux-arm64.tar.gz"
      sha256 "13e07b95d34cad628d7c0ed1bbcba7979361450bfe858cc4b44c032b99971c17"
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
