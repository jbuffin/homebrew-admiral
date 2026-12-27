class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.15.0/admiral-2.15.0-darwin-arm64.tar.gz"
      sha256 "082964ee6a973dcc29076523d26bcc0ebd73c6b2b5ab1aa25104695c32d9240c"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.15.0/admiral-2.15.0-linux-amd64.tar.gz"
      sha256 "4622e12f9cb93ab390df093b988815d1ca7682386b5062aee24832a1264d612b"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.15.0/admiral-2.15.0-linux-arm64.tar.gz"
      sha256 "5b0c4d98ce1ef9d5e5fef2815c3055b9412075d33ac5e010a2928bcd7f3bf825"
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
