cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "d892263ea5a1d4242e595131d43ef98975b85f605c512d3b78ab9cf946f99d05",
         intel: "cadf27e5ca3777b47c826b0e56e5cbbc03fb9c5e7a9d6d1ae4986cfa0932a03a"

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
