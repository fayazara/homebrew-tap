cask "designer" do
  version "0.1.4"
  sha256 "65be84af1a40b8ae748869d1a70d75d534116bdfd8292c8597c86284541890fe"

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
