class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.13.0/admiral-2.13.0-darwin-arm64.tar.gz"
      sha256 "77bd0cefefd959e026a5ab991dccf5514e6f2fda951ecd0c8c87bde4b526873b"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.13.0/admiral-2.13.0-linux-amd64.tar.gz"
      sha256 "96dd9195195848b03de5f8bf21b027244f7a34010642079cfeda8f60c0ee1b36"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.13.0/admiral-2.13.0-linux-arm64.tar.gz"
      sha256 "075ca0746de3f69a86e48231d9945c4c91aeb90947afee2fd6ee62b6735020a6"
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
