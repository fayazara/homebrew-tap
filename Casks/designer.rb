cask "designer" do
  version "0.1.3"
  sha256 "8256c5436623add89b15a8c0554ff11c9fac62301504c7c5df92ea1335dffc7f"

  url "https://github.com/fayazara/Designer/releases/download/v#{version}/Designer.dmg"
  name "Designer"
  desc "Native macOS design tool for interfaces, components and prototypes"
  homepage "https://github.com/fayazara/Designer"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Designer.app"

  zap trash: [
    "~/Library/Containers/com.fayazahmed.Designer",
  ]
end
