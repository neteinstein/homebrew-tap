# Homebrew formula for Delivery Hub. The source copy lives in the app repository at
# packaging/homebrew/delivery-hub.rb; keep the two in step.
#
# Releasing a new version: point `url` at the new commit (or tag) archive, update `version`
# to match Support/Info.plist, and set `sha256` to the output of
#   curl -L <url> | shasum -a 256
class DeliveryHub < Formula
  desc "Menu bar app that lists your parcels by the day they're expected"
  homepage "https://github.com/neteinstein/DeliveryTracking"
  url "https://github.com/neteinstein/DeliveryTracking/archive/eeb0782c6c9a391e3892bc1f51278cb4429cad19.tar.gz"
  version "1.0.1"
  sha256 "a910c83703598dc9d97f22233f994228185b10ee573ef3d908a3672a4a65b844"
  license "SUL-1.0"
  head "https://github.com/neteinstein/DeliveryTracking.git", branch: "main"

  depends_on macos: :sonoma

  # On macOS 27 and later, SwiftUI's @State is a macro, and the compiler plugin that expands it
  # comes with Xcode, not with the Command Line Tools. Without Xcode, Homebrew says so instead of
  # failing on compiler errors. scripts/build-app.sh then builds with that Xcode even when
  # xcode-select still points at the Command Line Tools.
  on_golden_gate :or_newer do
    depends_on xcode: :build
  end

  def install
    # Builds with the system Swift toolchain (up to macOS 26, the Xcode 16+ command line tools
    # are enough) and ad-hoc signs, exactly like a manual source build. SwiftPM's own sandbox
    # can't nest inside Homebrew's build sandbox ("sandbox_apply: Operation not permitted").
    system "scripts/build-app.sh", "--disable-sandbox"
    prefix.install "build/Delivery Hub.app"
  end

  def caveats
    <<~EOS
      Delivery Hub is a menu bar app. To start it once:
        open "#{opt_prefix}/Delivery Hub.app"

      The first time it runs, the app links itself into ~/Applications,
      unless /Applications already has it. The link goes through
      #{opt_prefix}, so it opens the newest version
      after brew upgrade. Finder and the Dock treat it as the app; Spotlight
      and Launchpad don't list linked apps. Remove the link and it stays
      removed. brew uninstall leaves the link behind:
        rm ~/Applications/"Delivery Hub.app"

      To start it at every login, use brew services (below) rather than
      "Open at login" in the app's Settings. The service runs the app from
      #{opt_prefix}, which keeps pointing at the newest version
      after brew upgrade. Leave the in-app switch off: only one copy runs at a
      time, so a second login item would just start and quit.

      Run brew services as the user who logs in to the desktop, even when
      Homebrew belongs to a separate admin account: from an account that
      isn't logged in, it fails with "Domain does not support specified
      action".

      brew upgrade doesn't restart a running Delivery Hub: it keeps
      running the old version until the new one starts, which has the old
      copy quit and takes its place. If you started it with brew services:
        brew services restart delivery-hub
      If you opened it yourself:
        open "#{opt_prefix}/Delivery Hub.app"

      The build is ad-hoc signed, so if you use live tracking macOS may ask
      once more, after an upgrade, to let Delivery Hub read its tracking key
      from your keychain. Your deliveries and settings are kept.
    EOS
  end

  service do
    run opt_prefix/"Delivery Hub.app/Contents/MacOS/DeliveryHub"
    process_type :interactive
  end

  test do
    assert_path_exists prefix/"Delivery Hub.app/Contents/MacOS/DeliveryHub"
  end
end
