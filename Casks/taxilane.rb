cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "991eb01a337c10740cff6ae30199e78620b0c9cb2e2460dcfd3281597a22926f",
         intel: "17337b443e14208e084869f98dd7c5930c5b71dcb7b691aac739bb999bf6bdda"

  url "https://github.com/CiroFeliu/Taxilane/releases/download/v#{version}/Taxilane-#{version}-#{arch}.dmg"
  name "Taxilane"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://taxilane.dev/"

  auto_updates false

  app "Taxilane.app"
  binary "#{appdir}/Taxilane.app/Contents/MacOS/Taxilane", target: "taxilane"
  binary "#{appdir}/Taxilane.app/Contents/app/resources/shogun", target: "shogun"
end
