cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "dd07bfc0dd324cda8b15036b23cb65b218234c9b202932788fb97e0651c1afbf",
         intel: "ca7c416319e84e49d7a5b043c954508e647a4675d77c2953c648f0d12831105f"

  url "https://github.com/nativeidea-dev/nativeidea/releases/download/v#{version}/NativeIDEA-#{version}-macos-#{arch}.zip"
  name "NativeIDEA"
  desc "Native AI IDE built with Go and NSGo"
  homepage "https://github.com/nativeidea-dev/nativeidea"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "NativeIDEA.app"

  zap trash: [
    "~/Library/Application Support/local.nativeidea.workbench",
    "~/Library/Caches/local.nativeidea.workbench",
    "~/Library/Logs/local.nativeidea.workbench",
    "~/Library/Preferences/local.nativeidea.workbench.plist",
  ]
end
