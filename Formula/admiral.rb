class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.17.0/admiral-2.17.0-darwin-arm64.tar.gz"
      sha256 "e97b2ebae560afc5762dd444686d9467e33d5d83ac540f98d5c76020adec6aa5"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.17.0/admiral-2.17.0-linux-amd64.tar.gz"
      sha256 "0e82dfceb7ae31e6a457e9634844d13c134f6760e27c5a812dc04e7b07a6fe7c"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.17.0/admiral-2.17.0-linux-arm64.tar.gz"
      sha256 "1e32527b1630479299d60c72cf3a237ba31bb418a20056d57cc1756d879f3165"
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
