cask "signet-wallet" do
  version "0.9.24"
  sha256 "a22183f5807de3ebfade8a911be2f56ff98217f562423e04e009f762b16de4c2"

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
