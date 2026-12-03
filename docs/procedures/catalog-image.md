# Add an image to the catalog

1. Check the admission rules: [reference/catalog-rules.md](../reference/catalog-rules.md).
2. Add or extend a source in bonk-catalog/sources/images, in the file of its family: the publisher's folder, its checksum file and a file name pattern. Use variants for editions and architectures. Never write an image address by hand.
3. Read the image header (MBR, GPT) by a range request: an image without a partition table does not enter until a vault route is proved.
4. Run the tests and a source check:

```bash
python3 -m unittest discover -s scripts
```

5. Open a pull request. The build check resolves every source and finds every checksum. Merging publishes the signed catalog.
6. Check in Bonk with bonk catalog list, and a simulated write:

```bash
bonk write --simulate drive.img \
  --image IMAGE_ID --size BYTES --yes
```

A new image enters without a boot proof; the weekly bench proves one image per family and type.
