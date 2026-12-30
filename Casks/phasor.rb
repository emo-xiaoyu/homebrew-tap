cask "phasor" do
  arch arm: "arm64", intel: "x64"

  version "5.0.0"
  sha256 arm:   "0cbc8d3a9e712218173b670fa29a1b043576cd7c82d0f7ed042c9a8aee6b2bad",
         intel: "a598e4bf9aec7f50a99e8e7c2fecec99cbb488e8be9b6118e50e274b19a65f4b"

  url "https://github.com/emo-xiaoyu/Phasor/releases/download/v#{version}/Phasor-#{version}-mac-#{arch}.dmg",
      verified: "github.com/emo-xiaoyu/Phasor/"
  name "Phasor"
  desc "Local-first multi-agent group chat, orchestration workbench & floating Agent Hub"
  homepage "https://github.com/emo-xiaoyu/Phasor"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Phasor.app"

  zap trash: [
    "~/Library/Application Support/Phasor",
    "~/Library/Caches/dev.phasor.workbench",
    "~/Library/Logs/Phasor",
    "~/Library/Preferences/dev.phasor.workbench.plist",
    "~/Library/Saved Application State/dev.phasor.workbench.savedState",
  ]

  caveats <<~EOS
    Phasor macOS builds are currently unnotarized.
    To install without Gatekeeper quarantine prompts, run:
      brew install --cask --no-quarantine emo-xiaoyu/tap/phasor

    If macOS blocks the first launch, clear the quarantine attribute with:
      xattr -cr /Applications/Phasor.app
  EOS
end
