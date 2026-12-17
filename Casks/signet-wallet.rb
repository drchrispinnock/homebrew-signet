cask "signet-wallet" do
  version "0.9.26"
  sha256 "c9fccac0f898db19154fa97b3f5194df61e064a735bff46c3e577d654d9d44fa"

  url "https://github.com/drchrispinnock/signet/releases/download/v#{version}/Signet-#{version}.zip"
  name "Signet"
  desc "Tezos wallet"
  homepage "https://signetwallet.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "signet"
  depends_on macos: :sequoia

  app "Signet.app"

  zap trash: [
    "~/Library/Application Scripts/org.tezos.signet",
    "~/Library/Caches/org.tezos.signet",
    "~/Library/Caches/Signet",
    "~/Library/HTTPStorages/org.tezos.signet",
    "~/Library/HTTPStorages/org.tezos.signet.binarycookies",
    "~/Library/Logs/Signet",
    "~/Library/Preferences/org.tezos.signet.plist",
    "~/Library/Saved Application State/org.tezos.signet.savedState",
    "~/Library/WebKit/org.tezos.signet",
  ]

  caveats <<~EOS
    Your accounts and keys are in ~/.signet, with backups in ~/.signet_backups.
    Uninstalling Signet, even with --zap, leaves both in place.
  EOS
end
