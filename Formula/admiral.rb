class Admiral < Formula
  desc "Visual dashboard that launches coding-agent sessions and lets you watch them"
  homepage "https://github.com/jbuffin/admiral"
  license "MIT"

  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    depends_on :macos

    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.16.0/admiral-2.16.0-darwin-arm64.tar.gz"
      sha256 "b0e7e9fec16d0316348f13a7b9623cba6588a6fcbb5fb286f900297ae53e84ce"
    end
  end

  on_linux do
    depends_on "python@3"

    on_intel do
      url "https://github.com/jbuffin/admiral/releases/download/v2.16.0/admiral-2.16.0-linux-amd64.tar.gz"
      sha256 "ca9ef866a235efacb6ddde1a4734a4e81870b359f1334f9ad8eeca2ba33099a8"
    end
    on_arm do
      url "https://github.com/jbuffin/admiral/releases/download/v2.16.0/admiral-2.16.0-linux-arm64.tar.gz"
      sha256 "92d76ddda26b389c5810bf6787a46ad2ecc4732a711e3018b90fb76e0f6eadd4"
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
