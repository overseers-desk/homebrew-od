# Homebrew cask for RobCo Terminal, which is an application rather than a
# command-line tool: it installs into /Applications.
# Install:
#   brew tap overseers-desk/od
#   brew install --cask robco-term

cask "robco-term" do
  version "0.5.0"
  sha256 "b25a829bfce4315984df04dee86654d0e0a0aa8efb6e052bc38114246bd405e4"

  url "https://github.com/overseers-desk/robco-term/releases/download/v#{version}/robco-term-#{version}-macos-arm64.dmg"
  name "RobCo Terminal"
  desc "Terminal emulator that behaves like a piece of hardware"
  homepage "https://github.com/overseers-desk/robco-term"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Apple Silicon only: no Intel or universal build is published, so an Intel
  # Mac is refused here rather than handed an app it cannot run. The macOS
  # floor is the bundle's own LSMinimumSystemVersion.
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "RobCo Terminal.app"

  # The terminal's own per-user files. The config file is the one a hand
  # edits, so it goes with the rest on an explicit zap and not before.
  zap trash: [
    "~/Library/Application Support/robco-term",
    "~/Library/Caches/robco-term",
  ]

  caveats <<~CAVEATS
    The app is unsigned, so macOS calls it damaged and refuses its first
    launch. Clear the quarantine attribute once and it opens:
      xattr -dr com.apple.quarantine "/Applications/RobCo Terminal.app"
  CAVEATS
end

