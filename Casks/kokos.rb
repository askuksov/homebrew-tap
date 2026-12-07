cask "kokos" do
  version "0.3.0"
  sha256 "868180da4eb0058b50453d1878f81445666bd9f47c0ce35c0ea05ada1a757718"

  url "https://github.com/askuksov/kokos-app/releases/download/v#{version}/Kokos_#{version}_aarch64.dmg"
  name "Kokos Password Manager"
  desc "Local-first, encrypted password manager"
  homepage "https://github.com/askuksov/kokos-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Kokos.app"

  uninstall quit: "dev.kuksov.kokos"

  zap trash: [
    "~/Library/Application Support/dev.kuksov.kokos",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/dev.kuksov.kokos.json",
    "~/Library/Application Support/Mozilla/NativeMessagingHosts/dev.kuksov.kokos.json",
    "~/Library/Caches/dev.kuksov.kokos",
    "~/Library/Preferences/dev.kuksov.kokos.plist",
    "~/Library/Saved Application State/dev.kuksov.kokos.savedState",
    "~/Library/WebKit/dev.kuksov.kokos",
  ]
end
