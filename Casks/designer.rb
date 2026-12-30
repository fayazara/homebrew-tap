cask "designer" do
  version "0.2.0"
  sha256 "86deab8c831a9a4695cb54dd9d72981a38333b0b2a0fa1d08e859d400fb88199"

  url "https://github.com/fayazara/Designer/releases/download/v#{version}/Designer.dmg"
  name "Designer"
  desc "Native macOS design tool for interfaces, components and prototypes"
  homepage "https://github.com/fayazara/Designer"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Designer.app"
  binary "#{appdir}/Designer.app/Contents/Resources/designer"

  zap trash: [
    "~/Library/Containers/com.fayazahmed.Designer",
  ]
end
