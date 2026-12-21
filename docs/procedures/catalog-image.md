# Add an image to the catalog

1. Check the admission rules: [reference/catalog-rules.md](../reference/catalog-rules.md).
2. Add or extend a source in bonk-catalog/sources/images, in the file of its family: the publisher's folder, its checksum file and a file name pattern. Use variants for editions and architectures. Never hard-code an image address.
3. Read the image header (MBR, GPT) by a range request. An image without a partition table is listed, and written only through a route proved under QEMU or on request with --anyway, as [reference/catalog-rules.md](../reference/catalog-rules.md#admission) states.
4. Run the tests, then read the real sources without signing, as the check of the pull request does, with gh signed in:

```bash
python3 -m unittest discover -s scripts
python3 scripts/bonk_sources.py FantasmaGlad/Bonk bonk
python3 scripts/generate.py --no-compute \
  --bonk bonk --output out/v2
```

5. Open a pull request once its issue has agreed on the image. The build check resolves every source and finds every checksum. Merging publishes the signed catalog.
6. Check in Bonk with bonk catalog list, and a simulated write:

```bash
bonk write --simulate drive.img \
  --image IMAGE_ID --size BYTES --yes
```

The weekly bench boots one image per family and type.
