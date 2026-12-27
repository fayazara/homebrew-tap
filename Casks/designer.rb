cask "designer" do
  version "0.1.2"
  sha256 "42d920db00ce27ca57cf8a73a7788ec868be9443d36e1ecc6f4300de9946e2b7"

  url "https://github.com/fayazara/Designer/releases/download/v#{version}/Designer.dmg"
  name "Designer"
  desc "Native macOS design tool for interfaces, components and prototypes"
  homepage "https://github.com/fayazara/Designer"

  auto_updates true
  depends_on macos: ">= :tahoe" # Homebrew has no macOS 27 symbol yet; Sparkle enforces 27.2

  app "Designer.app"

  zap trash: [
    "~/Library/Containers/com.fayazahmed.Designer",
  ]
end
