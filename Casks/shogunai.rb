cask "shogunai" do
  arch arm: "arm64", intel: "x64"

  version "0.14.0"
  sha256 arm:   "032ecf4ab0322566a421f8cb0fe8ecd7898af749f8b3150e1a0569f90adf7c5b",
         intel: "89eea964862365869ba14be3e64d395b607badeaf8d9e5f69f047610ee3aada0"

  url "https://github.com/LuxionServer/ShogunAi/releases/download/v#{version}/ShogunAi-#{version}-#{arch}.dmg"
  name "ShogunAi"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://github.com/LuxionServer/ShogunAi"

  auto_updates false

  app "ShogunAi.app"
  binary "#{appdir}/ShogunAi.app/Contents/MacOS/ShogunAi", target: "shogun"
end
