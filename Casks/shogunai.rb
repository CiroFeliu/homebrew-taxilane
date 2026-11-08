cask "shogunai" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "00ee6c5bc15f708885e3a94eb4364de80cfc634b961a4f1d0727ee7466184a96",
         intel: "f58da4fcc6a070ad59f0e77a080dad4c396839567a7f5dc5b98723ca0def139f"

  url "https://github.com/LuxionServer/ShogunAi/releases/download/v#{version}/ShogunAi-#{version}-#{arch}.dmg"
  name "ShogunAi"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://github.com/LuxionServer/ShogunAi"

  auto_updates false

  app "ShogunAi.app"
  binary "#{appdir}/ShogunAi.app/Contents/MacOS/ShogunAi", target: "shogun"
end
