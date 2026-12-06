cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "4ecf68a3948214466ba5651dd9d56ed1993a601061e3fa3d71479d7f1287a87e",
         intel: "ed4416014a22c2674c08e48de96bb365a2b94834b72272c90d0c1f9016f84c0f"

  url "https://github.com/CiroFeliu/Taxilane/releases/download/v#{version}/Taxilane-#{version}-#{arch}.dmg"
  name "Taxilane"
  desc "Worktree layer for AI agents: provision, inspect and clean Git worktrees"
  homepage "https://taxilane.dev/"

  auto_updates false

  app "Taxilane.app"
  binary "#{appdir}/Taxilane.app/Contents/MacOS/Taxilane", target: "taxilane"
  binary "#{appdir}/Taxilane.app/Contents/app/resources/shogun", target: "shogun"

  zap quit:   "dev.taxilane",
      script: {
        executable: "/bin/sh",
        args:       [
          "-c",
          'for launcher in "$0" "$1"; do if [ -x "$launcher" ]; then "$launcher" uninstall --yes; exit 0; fi; done',
          "#{appdir}/Taxilane.app/Contents/MacOS/Taxilane",
          "#{staged_path}/Taxilane.app/Contents/MacOS/Taxilane",
        ],
      },
      trash:  "~/.taxilane"
end
