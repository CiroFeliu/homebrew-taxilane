cask "shogunai" do
  arch arm: "arm64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "0d27c63ab1bcbe59a5f179a630b7b6b883ae4d804ab852cec863f22113b2cba5",
         intel: "c86bb6b65748a72f93db1270abd7c91abe6e55ea99748afb72dc1113d13e5c50"

  url "https://github.com/LuxionServer/ShogunAi/releases/download/v#{version}/ShogunAi-#{version}-#{arch}.dmg"
  name "ShogunAi"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://github.com/LuxionServer/ShogunAi"

  auto_updates false

  app "ShogunAi.app"
  binary "#{appdir}/ShogunAi.app/Contents/MacOS/ShogunAi", target: "shogun"
end
