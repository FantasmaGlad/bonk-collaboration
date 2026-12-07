# Architecture

Nine libraries and one binary. The dependency rules are checked by a test in crates/bonk/tests.

## Dependency rules

bonk-core depends on no other crate of the workspace and on no system API.

bonk-catalog depends on bonk-core and bonk-net. bonk-net owns the network route (proxy, Tor, HTTP client) and depends on no other crate of the workspace; bonk-cli, bonk-gui and bonk-android use it.

bonk-ops depends on bonk-core and bonk-hal, never on bonk-catalog: it has no network.

bonk-cli and bonk-gui do not know each other.

System-specific code lives in bonk-hal, behind the Platform trait. Two known exceptions: display variables in bonk-gui, accepted by the test, and bonk-android.

bonk-gui and bonk-android both build on bonk-ui, which holds screen state and rules without drawing.

## Path of a write

1. With --image, the signed catalog gives the address and the checksum.
2. An address is downloaded into the cache, after the target and the confirmation are checked.
3. The write job opens the image once, through its reader when it is compressed or, from the next release, inside a zip archive or a virtual machine disk (vhd, vhdx, qcow2, vmdk), analyzes it, chooses the route (raw, Windows extraction, hybrid, or a refusal that names the alternative), and checks the checksum.
4. The target is opened with the right elevation (UDisks2, UAC helper, authopen), unmounted, its identity checked again.
5. Write in 4 MiB blocks, flushed every 16 MiB so the progress follows the drive and not the system cache, read back with the cache dropped, GPT repair, read the table again.

## Contracts

Error codes Exxxx go by hundreds: 0 usage, 1 disks, 2 safety, 3 image, 4 write, 5 configuration, 6 service, 7 format; bonk explain gives the text. Exit codes run from 0 to 6: 1 runtime, 2 usage, 3 target refused, 4 read-back, 5 cancelled, 6 source. JSON output is versioned, and bonk schema prints the schemas. bonk serve speaks JSON lines with a protocol version.

## Outside the Bonk repository

bonk-catalog publishes the signed manifest; bonk-packages, homebrew-bonk, BonkWeb and bonk-security serve packages and pages. See [repositories.md](../repositories.md).
