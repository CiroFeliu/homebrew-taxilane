cask "taxilane" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "8bda6afd2411d5642b0f247c4c6150a7980709957763163b638cc85284981582",
         intel: "bebc873579a49176570d85a686a8c4531b2dea7f73295a2d538d5bd7231fb200"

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
