# Security model

What Bonk guarantees, what it does not, and why each guarantee holds: the trust boundaries, the threats considered, the design principles applied and the countermeasure to each common weakness. Reports follow [SECURITY.md](../SECURITY.md).

## Guarantees

| Subject | Guarantee and mechanism | Proof |
| :--- | :--- | :--- |
| System disks | a system disk of the host is never listed nor written: the safety filter of bonk-hal marks each disk Offered, Hidden or Excluded; the identity of the target is checked again immediately before the write, and a change gives E2002; beside a disk with the same serial number, or none, and the same size, a write needs a known port for each, otherwise it gives E2001 | bonk debug filter; filter tests replayed on captures of real systems |
| Write gate | every write passes the same safeguards: one write gate, crates/bonk-ops/src/job, used by the command line, the service and the window | crates/bonk/tests/architecture.rs |
| Drive content | the drive holds the image that was asked for: SHA-256 of the image checked before the write; drive read back and compared after, with the system cache dropped | exit code 4 on a read-back mismatch |
| Catalog | the catalog is the one that was published: Ed25519 signature checked before the manifest is parsed, against two keys compiled into Bonk; expiry date; sequence number that refuses an older catalog | crates/bonk-catalog/src/manifest/verify.rs |
| Catalog images | an image is the file its publisher released: https address, signed SHA-256 and signed size; the download stops at the signed size (E3008) | [write.md](write.md#downloads) |
| Network route | the route chosen is the route used: one route for the process, owned by bonk-net; a proxy or a Tor client that does not answer is an error, never a direct connection | test every_connection_takes_the_bonk_net_route |
| Privacy | nothing is sent about the user: no telemetry; the network serves only the catalog and the downloads the user asks for | [hosts-contacted.md](hosts-contacted.md) |
| Release files | a release file is the one CI built: Sigstore provenance attestation; SHA256SUMS signed by the release key; signed package repositories | gh attestation verify FILE --repo FantasmaGlad/Bonk |

## Limits

Bonk runs with the rights of its user. A host already controlled by an attacker, with root or administrator rights, can change the image, the drive or Bonk itself: no guarantee above survives it.

A checksum proves that a file is the one its publisher released, not that the release is harmless. Bonk does not audit the systems it writes.

An image given by its address or as a local file carries no signed size and no signed checksum: the checksum given by the user is the only reference.

Certificate revocation is not checked online, since such a request would leave outside the proxy or Tor ([network.md](network.md#certificates)). Integrity rests on the catalog signature and on the checksum of each image, not on TLS alone.

A catalog replayed by an attacker who controls the network is refused once a newer sequence number was seen, and in every case after its expiry, 14 days after it was signed.

The vault boots with Secure Boot disabled: its GRUB is not signed by Microsoft ([vault.md](vault.md)).

The drive itself is not trusted hardware. A key that reports a false capacity or alters data after the read back is outside what a write can prove.

## Trust boundaries

| Boundary | What crosses it | Control |
| :--- | :--- | :--- |
| User | commands, paths, addresses, settings | command line parsed by clap into typed values; --yes required to write; a setting never authorizes a write |
| Web page | a bonk://install/ID link | the link carries a catalog identifier, checked as lowercase ASCII of 128 bytes at most; the window opens with the image chosen and writes nothing |
| Network | catalog, checksum files, images | TLS 1.2 or 1.3 through rustls, system trusted roots; signature and checksum checked on what was received; every response read under a size limit |
| Catalog | manifest fields | signature first, then a strict parse: https addresses only, http admitted for an onion mirror, relative paths without .. for vault files, plain file names, 64 hexadecimal digits per checksum |
| Image file | partition tables, ISO 9660, UDF, WIM, zip, 7z, vhd, vhdx, qcow2, vmdk, compressed streams | readers in bonk-core, which forbids unsafe code; sizes and offsets bounded before any allocation; one fuzz target per reader |
| Elevated side | one disk handle | Bonk never starts elevated; UDisks2 and polkit, authopen or the UAC helper open the one disk asked for; the helper filters the disk again and serves only that disk; image readers never run elevated |
| Target disk | sectors written, sectors read back | exclusive open, unmount, identity checked again, read back compared |
| Service client | JSON lines on standard input | bonk serve listens on no socket; it applies the safeguards of the command line and runs one write at a time |

## Threats

| Threat | Countermeasure |
| :--- | :--- |
| Wrong disk | system disks are excluded; internal disks are hidden unless asked for and need --force or a confirmation; the target is named by a stable identifier; --dry-run prints the plan |
| Swapped disk | the disk behind a name changes between the choice and the write: identity checked again immediately before the write (E2002), and a twin without a port of its own is refused (E2001); in the window and the application, the button that erases waits three seconds after a change of drive or page and ignores a press during the second after it moved |
| Crafted image | memory-safe readers, bounded sizes, typed errors, fuzzing in CI with a kept corpus, no elevated rights while reading |
| Tampered download | signature, expiry and sequence of the catalog; SHA-256 and size of each image |
| Observed traffic | socks5h, https proxy or Tor only; names resolved by the proxy; no fallback to a direct connection; HTTPS_PROXY and ALL_PROXY ignored |
| Proxy password | kept in proxy-credentials, apart from the settings, private to its user (mode 0600 on Unix) and used only with the address it was saved for; never in a process argument, masked in every output, wiped from memory when dropped |
| Web page | bonk:// carries an identifier only; a write needs a confirmation in the window |
| Supply chain | Cargo.lock and --locked builds; cargo deny on advisories, licenses and sources; pinned compiler; actions pinned by commit; zizmor, actionlint and CodeQL required on every pull request; signing keys read only in environments limited to main or to release tags; the catalog key, the release key, the Android keystore and the package keys in jobs that run no code of their repository |
| Replaced release | a release built only from a tag signed by the release key on a commit of main ([release.md](../procedures/release.md#steps)); attestation, signed SHA256SUMS, signed repositories; the install scripts check signature and checksum before installing |

## Design principles

Least privilege: the interface never runs as root or administrator, only the disk open is elevated, and the Android application declares six permissions and no storage permission ([network.md](network.md#android)).

Complete mediation: one write gate and one network route, each enforced by a test that fails when code goes around it.

Fail closed: an unreadable configuration closes the network; an unreachable proxy is an error; an image without a proved route is refused with the alternative named (E3006); a catalog without a valid signature is not read.

Economy of mechanism: as few dependencies as possible, each one justified; partition tables, FAT32, exFAT and the BIOS boot code are written by Bonk's own code, so every host writes the same bytes.

Open design: no guarantee rests on a secret other than the signing keys. Source, formats, catalog rules and this page are public.

Separation of privilege: bonk-core touches no system API, bonk-ops has no network, and bonk-cli and bonk-gui do not know each other; the window writes through a bonk write subprocess.

Input validation at the boundary: every value from outside becomes a typed value or a typed error where it enters; inside, the code trusts its types.

## Common weaknesses

The CWE Top 25 of 2025, in its order. A weakness that needs a component Bonk does not have is marked as not applicable, with the reason.

| Weakness | Name and scope | Countermeasure |
| :--- | :--- | :--- |
| CWE-79 | cross-site scripting: websites | static files, no user content stored or echoed by a server; Content-Security-Policy on every site ([hardening](#hardening)) |
| CWE-89 | SQL injection: not applicable | Bonk and its sites use no SQL database |
| CWE-352 | cross-site request forgery: websites, bonk:// | the sites hold no session and change no state; a bonk:// link selects an image and writes nothing |
| CWE-862 | missing authorization: disk access | a raw disk is opened only through the system's own authorization: polkit, UAC, authopen |
| CWE-787 | out-of-bounds write: readers, FAT32 and exFAT writers | Rust bounds checks; unsafe code forbidden in bonk-core, bonk-net, bonk-catalog and bonk-ops |
| CWE-22 | path traversal: catalog, archives, downloads | catalog paths must be relative without .. or a drive letter; a download name is one plain path segment; the cache is keyed by checksum; files of an ISO are written into the FAT32 that Bonk creates on the target, never onto the host |
| CWE-416 | use after free: all code | Rust ownership; unsafe code limited to system and JNI calls in bonk-hal, bonk-optical, bonk-gui and bonk-android |
| CWE-125 | out-of-bounds read: readers | Rust bounds checks; sizes and offsets bounded before use; fuzzing |
| CWE-78 | OS command injection: host tools | tools run by argument vector, without a shell; the one PowerShell script takes only numbers and a filesystem name from a closed list, and the label through an environment variable |
| CWE-94 | code injection: catalog, links | no value from outside is evaluated as code; a link or a catalog entry is data, checked field by field |
| CWE-120 | classic buffer overflow: all code | no unchecked copy in safe Rust; see CWE-787 |
| CWE-434 | unrestricted upload: not applicable | no component accepts an upload |
| CWE-476 | NULL pointer dereference: all code | no null in safe Rust; an absent value is an Option |
| CWE-121 | stack-based buffer overflow: all code | see CWE-787 |
| CWE-502 | deserialization of untrusted data: catalog, service | signature checked before parsing; serde into closed types, unknown format versions refused; no object graph or code is deserialized |
| CWE-122 | heap-based buffer overflow: all code | see CWE-787 |
| CWE-863 | incorrect authorization: disk access | the elevated side filters the disk again and serves one disk; the safety filter is pure code tested on captures |
| CWE-20 | improper input validation: every boundary | typed parse at the boundary; release builds keep integer overflow checks (overflow-checks in Cargo.toml) |
| CWE-284 | improper access control: configuration, helper | configuration and proxy credentials files mode 0600, replaced by rename under an exclusive lock; the UAC helper checks that its pipe belongs to the process that started it |
| CWE-200 | exposure of sensitive information: logs, diagnose | bonk diagnose masks serial numbers and the user name; the proxy password is masked in every output; nothing is sent |
| CWE-306 | missing authentication for a critical function: write, service | --yes or a confirmation for every write; bonk serve has no network listener |
| CWE-918 | server-side request forgery: not applicable | Bonk is not a server; it requests only the catalog host and the https addresses of the signed catalog or of the user |
| CWE-77 | command injection: host tools | see CWE-78 |
| CWE-639 | authorization bypass through a user-controlled key: not applicable | no multi-user resource is addressed by a key |
| CWE-770 | allocation without limits: readers, downloads | sizes bounded before allocation; downloads stop at the signed size; responses read under a limit; identifiers of 128 bytes, proxy addresses of 2048 bytes, credentials of 255 bytes at most |

## Hardening

Release builds keep integer overflow checks (overflow-checks in Cargo.toml).

The build workflow reads the headers of every executable it produces. It refuses a Linux or FreeBSD executable that is not position independent, lacks full RELRO or has an executable stack, the static musl ones included, and a Windows executable without ASLR, DEP or Control Flow Guard (.github/workflows/build.yml).

The sites bonk-os.app, packages.bonk-os.app, docs.bonk-os.app, security.bonk-os.app and catalog.bonk-os.app send Content-Security-Policy, Strict-Transport-Security, X-Content-Type-Options: nosniff and X-Frame-Options. catalog.bonk-os.app serves the signed catalog read by Bonk and one HTML page.

## Verification

Every pull request runs the tests, clippy with warnings as errors, CodeQL, zizmor and actionlint. Readers of outside formats are fuzzed in CI. Line coverage is measured every week, with a floor of 80 %, and the linux-x86_64 release executable is built twice and compared. A drive written by Bonk is booted under QEMU in BIOS, UEFI and Secure Boot before each release ([../procedures/ci.md](../procedures/ci.md)), and the checks of [../hardware-tests.md](../hardware-tests.md) run on real hardware.
