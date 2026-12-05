cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "060b3399ba5b2fadf418a4060a65bc7b62d5a38aa98ec04a6962745a4beb7548",
         intel: "2e419e54e87b4c2978f263d0d6ffd8ae6001a722a2f2e9ea92e2fe1672121cfa"

  url "https://github.com/CiroFeliu/Taxilane/releases/download/v#{version}/Taxilane-#{version}-#{arch}.dmg"
  name "Taxilane"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://taxilane.dev/"

  auto_updates false

  app "Taxilane.app"
  binary "#{appdir}/Taxilane.app/Contents/MacOS/Taxilane", target: "taxilane"
  binary "#{appdir}/Taxilane.app/Contents/app/resources/shogun", target: "shogun"
end
