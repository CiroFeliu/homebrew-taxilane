cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "01f7c0dbc42955783a6d88f4e68b0bbcec9f3849d8c43f422b0191fccc33245f",
         intel: "bb1fc37d81c6392913ff696b43f7739e6aa0592765520b0c9e5f6c8a7cffd45b"

  url "https://github.com/CiroFeliu/Taxilane/releases/download/v#{version}/Taxilane-#{version}-#{arch}.dmg"
  name "Taxilane"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://taxilane.dev/"

  auto_updates false

  app "Taxilane.app"
  binary "#{appdir}/Taxilane.app/Contents/MacOS/Taxilane", target: "taxilane"
  binary "#{appdir}/Taxilane.app/Contents/app/resources/shogun", target: "shogun"
end
