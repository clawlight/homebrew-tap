class Clawlight < Formula
  desc "TUI dashboard and macOS menu bar indicator for Claude Code, opencode, Codex, and Copilot sessions"
  homepage "https://github.com/clawlight/clawlight-cli"
  version "0.13.2"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/clawlight/clawlight-cli/releases/download/v0.13.2/clawlight-v0.13.2-aarch64-apple-darwin.tar.gz"
    sha256 "5a958f84c9a419bdb8344c526645270721b9638ac448a85f77c486f95fdf8b22"
  else
    url "https://github.com/clawlight/clawlight-cli/releases/download/v0.13.2/clawlight-v0.13.2-x86_64-apple-darwin.tar.gz"
    sha256 "ac6c00c241bd0682f0bbce56de3770f3cf9fb561b2123256d17aa2fb87493016"
  end

  def install
    bin.install "clawlight"
  end

  def caveats
    <<~EOS
      Just run:

        clawlight

      The first launch registers hooks for Claude Code and every detected
      coding agent (opencode, Codex CLI, GitHub Copilot CLI) and starts the
      menu bar daemon (a LaunchAgent that runs at login) automatically.
      Prefer to set it up without opening the dashboard? Run:

        clawlight install

      Either way the menu bar icon appears immediately and auto-starts
      on subsequent logins.

      To remove everything:

        clawlight uninstall
    EOS
  end

  test do
    assert_match "clawlight",
      shell_output("#{bin}/clawlight --help")
  end
end
