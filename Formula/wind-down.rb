# Homebrew formula for Wind-down (called Bedtime up to 1.0.2; formula_renames.json maps the
# old bedtime formula here). The source copy lives in the app repository at
# packaging/homebrew/wind-down.rb; keep the two in step.
#
# Releasing a new version: point `url` at the new commit (or tag) archive, update `version`
# to match Support/Info.plist, and set `sha256` to the output of
#   curl -L <url> | shasum -a 256
class WindDown < Formula
  desc "Menu bar app that winds your Mac down at night: mute, dim, warm, Focus, quit apps"
  homepage "https://github.com/neteinstein/MacOS-Wind-down"
  url "https://github.com/neteinstein/MacOS-Wind-down/archive/e5571d37da0975ce9abf18d2b7a324036a71981a.tar.gz"
  version "1.0.8"
  sha256 "73d0b2d12d4ec550cb4aed548d08374bf82eb0f53f8ecd06866c66bf277e37ec"
  license "SUL-1.0"
  head "https://github.com/neteinstein/MacOS-Wind-down.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # Builds with the system Swift toolchain (Xcode 15+ command line tools are enough)
    # and ad-hoc signs, exactly like a manual source build. SwiftPM's own sandbox can't
    # nest inside Homebrew's build sandbox ("sandbox_apply: Operation not permitted").
    system "scripts/build-app.sh", "--disable-sandbox"
    prefix.install "build/Wind-down.app"
  end

  def caveats
    <<~EOS
      Wind-down is a menu bar app. To start it once:
        open "#{opt_prefix}/Wind-down.app"

      To start it at every login, use brew services (below) rather than
      "Open Wind-down at login" in the app's Settings: the service runs the app
      from #{opt_prefix}, which keeps pointing at the newest version after
      brew upgrade. Only one copy runs at a time.
        brew services start neteinstein/tap/wind-down

      Coming from Bedtime (the app's old name)? Wind-down takes over its rules
      the first time it runs. If you started Bedtime with brew services, start
      Wind-down's service instead:
        brew services start neteinstein/tap/wind-down

      If Homebrew refuses to load the formula from an untrusted tap, run:
        brew trust --formula neteinstein/tap/wind-down

      brew upgrade doesn't restart a running Wind-down. If you started it with
      brew services:
        brew services restart wind-down
      If you opened it yourself, open it again: the new version takes over.

      The build is ad-hoc signed, so macOS asks again after each upgrade for
      the permissions Wind-down uses (notifications, and System Events for
      Dark Mode). Your rules are kept.
    EOS
  end

  service do
    run opt_prefix/"Wind-down.app/Contents/MacOS/WindDown"
    process_type :interactive
  end

  test do
    assert_path_exists prefix/"Wind-down.app/Contents/MacOS/WindDown"
  end
end
