# homebrew-tap

Homebrew formulas for [neteinstein](https://github.com/neteinstein)'s projects.

## [Calendar Hub](https://github.com/neteinstein/Calendar-Hub)

A tiny macOS menu bar app that copies meetings from your client calendars into your main
calendar. The formula builds it from source on your Mac (needs macOS 14+ and the Xcode 15+
command line tools).

```bash
brew install neteinstein/tap/calendar-hub
open "$(brew --prefix)/opt/calendar-hub/Calendar Hub.app"
```

`brew install --HEAD neteinstein/tap/calendar-hub` builds the latest `main` instead of the
pinned version. Update with `brew update && brew upgrade calendar-hub`.

Calendar Hub was called Calendar Sync (formula `calendar-sync`) up to 2.0.19. `brew update` picks up the rename and `brew upgrade` moves an existing install across.

## [Delivery Hub](https://github.com/neteinstein/DeliveryTracking)

A macOS menu bar app that lists the parcels you're waiting for by the day they're expected, each
tagged with the shop it came from and the carrier that brings it, with the tracking number and
the pickup PIN at hand. The formula builds it from source on your Mac (needs macOS 14+ and the
Xcode 16+ command line tools; on macOS 27 and later, Xcode itself).

```bash
brew install neteinstein/tap/delivery-hub
open "$(brew --prefix)/opt/delivery-hub/Delivery Hub.app"
```

`brew install --HEAD neteinstein/tap/delivery-hub` builds the latest `main` instead of the pinned
version. Update with `brew update && brew upgrade delivery-hub`.

## [Private DNS](https://github.com/neteinstein/MacOS-MenuBar-DNS-Changer)

A macOS menu bar app that turns on encrypted DNS (DNS over TLS) with a provider you choose, in one
click: Cloudflare, Quad9, Mullvad, NextDNS and more. The formula builds it from source on your Mac
(needs macOS 13+ and the Xcode 15+ command line tools).

```bash
brew install neteinstein/tap/macos-dns-changer
open "$(brew --prefix)/opt/macos-dns-changer/Private DNS.app"
```

`brew install --HEAD neteinstein/tap/macos-dns-changer` builds the latest `main` instead of the
pinned version. Update with `brew update && brew upgrade macos-dns-changer`.

## [Wind-down](https://github.com/neteinstein/Wind-down)

A macOS menu bar app that winds your Mac down at night on rules you set: it mutes the sound and
brings it back in the morning, dims and warms the screen, turns on a Focus, quits the apps that
keep you up and reminds you it's time. The formula builds it from source on your Mac (needs
macOS 14+ and the Xcode 15+ command line tools).

```bash
brew install neteinstein/tap/wind-down
open "$(brew --prefix)/opt/wind-down/Wind-down.app"
```

`brew install --HEAD neteinstein/tap/wind-down` builds the latest `main` instead of the pinned
version. Update with `brew update && brew upgrade wind-down`.

Wind-down was called Bedtime (formula `bedtime`) up to 1.0.2. `brew update` picks up the rename and `brew upgrade` moves an existing install across; Wind-down takes over Bedtime's rules the first time it runs.
