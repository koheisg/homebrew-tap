cask "emacx" do
  version "0.2.1"
  sha256 "bcb698bb82013c5191665c682dc0d3242664e030d2f88c8a00ac7c597aba5db3"

  url "https://github.com/koheisg/emacx/releases/download/v#{version}/Emacx-#{version}.zip"
  name "Emacx"
  desc "Menu bar app adding missing Emacs-style keybindings and clipboard history"
  homepage "https://github.com/koheisg/emacx"

  depends_on macos: :ventura

  app "Emacx.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would block it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Emacx.app"],
        writable_paths: ["Emacx.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.koheisg.emacx"

  zap trash: "~/Library/Preferences/com.koheisg.emacx.plist"
end
