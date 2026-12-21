class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.12.0/admiral-2.12.0-darwin-arm64.tar.gz"
      sha256 "244a6e0adf913aa85059162ccedd831206366eea45c636a590d16d3db0059b58"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.12.0/admiral-2.12.0-linux-amd64.tar.gz"
      sha256 "02cbe64f56ab07d65abf38c5c3c8bec96552b46c3dd036f7d5cc79d96cba74b9"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.12.0/admiral-2.12.0-linux-arm64.tar.gz"
      sha256 "6fc06aa4f55fce40971b2fac317dd941c3b097fb2665c36e869de402ef85843b"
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
      "systemctl --user restart admiral"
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
