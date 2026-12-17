# Architecture

Ten libraries and one binary. The test crates/bonk/tests/architecture.rs checks the dependency rules.

## Dependency rules

bonk-core depends on no other crate of the workspace and on no system API.

bonk-catalog depends on bonk-core and bonk-net. bonk-net owns the network route (proxy, Tor, HTTP client) and depends on no other crate of the workspace; bonk-cli, bonk-ui, bonk-gui and bonk-android use it.

bonk-ops depends on bonk-core, bonk-hal and bonk-optical, never on bonk-catalog: it has no network.

bonk-cli and bonk-gui do not know each other.

System-specific code lives in bonk-hal, behind the Platform trait, and bonk_hal::platform::current() is the one place that picks the system. Known exceptions: the display variables and the bonk:// link that bonk-gui reads before the window opens, accepted by the test; the transports of bonk-optical, SG_IO on Linux and the USB bulk-only transport over a drive that termux-usb hands over under Termux or that the Android API hands to the application; bonk-android.

bonk-gui and bonk-android both build on bonk-ui, which holds screen state and rules without drawing.

## Path of a write

1. With --image, the signed catalog gives the address, the checksum and the size.
2. An address is downloaded into the cache, after the target and the confirmation are checked.
3. The write job opens the image once, through its reader when it is compressed or inside a zip or 7z archive or a virtual machine disk (vhd, vhdx, qcow2, vmdk), analyzes it, chooses the route (raw, Windows extraction, hybrid, or a refusal that names the alternative), and checks the checksum.
4. The target is opened with the right elevation (UDisks2, UAC helper, authopen; as root on FreeBSD), unmounted, its identity checked again.
5. Write in 4 MiB blocks, flushed every 16 MiB so the progress follows the drive and not the system cache, read back with the cache dropped, or with a warning when it cannot be, GPT repair, read the table again. A cancel stops between two blocks.

What each step reads and writes: [write.md](write.md).

## Disks

bonk-core writes to the BlockDevice trait, with aligned access and typed errors; MemoryDevice implements it for tests, and FileDevice, in bonk-hal, for image files.

The safety filter in bonk-hal is pure code: it marks each disk Offered, Hidden or Excluded, with every reason, and bonk debug filter shows them.

Linux lists disks through /sys/block, /proc/self/mountinfo, /proc/swaps and the udev database, without privilege. Windows, macOS and FreeBSD collect raw facts with little code (diskutil on macOS, the kern.geom.confxml sysctl on FreeBSD), and pure code normalizes them. Captures of real systems replay this code in tests without reading the system; serial numbers and the user name are masked as `<serial>` and `<user>`.

The window never starts elevated. The disk is opened by the first opener that succeeds: the caller itself, then UDisks2 and polkit on Linux or authopen on macOS, then the elevated helper on Windows. FreeBSD has no such opener: the command line is run as root, through doas or sudo. The Windows helper filters the disk again, locks it, opens it, hands the handle to the unelevated client and serves only that disk; image decoders never run elevated. A disk whose identity changed before the write is refused with E2002.

## Contracts

Error codes Exxxx are grouped by their first digit: 0 usage, 1 disks, 2 safety, 3 image, 4 write, 5 configuration, 6 service, 7 format and vault; bonk explain gives the text. Exit codes run from 0 to 6: 1 runtime, 2 usage, 3 target refused, 4 read-back, 5 cancelled, 6 source. JSON output is versioned, and bonk schema prints the schemas.

A setting comes from its command-line option, then its BONK_ variable, then the configuration file, then its default.

bonk serve speaks JSON lines on standard input and output, with the protocol version 1, raised by an incompatible change. It applies the safeguards of the command line, runs one write at a time, and stops the running operation between two blocks when its input closes.

## Outside the Bonk repository

bonk-catalog publishes the signed manifest; bonk-packages, homebrew-bonk, bonk-overlay, BonkWeb and bonk-security serve packages and pages. See [repositories.md](../repositories.md).
