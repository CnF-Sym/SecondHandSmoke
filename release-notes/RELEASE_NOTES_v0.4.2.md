# Second Hand Smoke 0.4.2 — public beta

**Download** `SecondHandSmoke-0.4.2.dmg` below, open it, and drag Second Hand
Smoke to Applications. Signed and notarized, so it opens like any other Mac app.

Needs an Apple Silicon Mac on macOS 13 or later. Install ffmpeg
(`brew install ffmpeg`) for metadata, proxies, sync and dailies. Copying,
verification and the format gate work without it.

This is a beta. Run it alongside whatever you use now for a shoot or two
before you trust it alone. If it ever calls a card safe when it wasn't,
[open an issue](https://github.com/CnF-Sym/SecondHandSmoke/issues/new/choose)
or email hello@cnfworks.com and everything else waits.

---

## What changed in 0.4.2

**Format clearance needs the drives connected.** A missing or unreachable
destination no longer counts toward clearing a card. Before, a missing folder
was treated like an unplugged drive, so renaming or removing that folder on a
drive that was still attached could leave the card cleared. The catalog keeps
the historical verification; clearing now needs the copies at their recorded
paths, at their verified sizes. This presence and size check sits alongside
**Re-read drives**, which is still the way to get a fresh checksum.

**A drive put away after wrap no longer blocks the rest of the day.** Proxies,
the editorial handoff and manifest writing now check that the originals were
verified on enough separate drives, not the format gate. With a backup drive
unplugged you can still build proxies and the handoff from the primary. Each
of those steps checks the file it reads before reading it.

**Reports say what happened instead of going red.** A card that was verified
but has a drive offline now shows *DO NOT FORMAT — verified earlier, drive not
connected now* in amber, and names the drive. It is still a no for formatting.

**Manifests never land on the boot disk.** Writing manifests skips any
destination that isn't connected and tells you, instead of recreating the
drive's path on the internal disk.
