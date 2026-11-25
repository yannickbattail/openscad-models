# ImageInMug

Put an image on a mug that uses nutella glass (200g size).

If you pour hot beverage in it when it cools down the glass may be stuck in the mug, so put hot water in it to detach it

## Updates

- v1: 1st design

## How to print it

Material: Prefer ABS to PLA (PETG ... I don't know), because PLA will crack (and the glass way stuck) after a few temperature changes.

## Customizable variables

- `part`: default "all", part to generate: all, ball, stick
- `size`: default 50, size of the model
- `$fn`: resolution

## Sources

Sources available [here](https://github.com/yannickbattail/openscad-models/tree/main/mug/ImageInMug)

## Generate

Command to generate for all the presets: png image, webp animation, 3mf 3D model and mosaic of all the presets

```bash
npx openscad-generate@latest generate --mosaicFormat 2,2 --configFile ImageInMug.yaml ./ImageInMug.scad
```

You can add the option `--parallelJobs 7` before the .scad file to generate in parallel. (optimal number is your CPU number of cores minus 1)

Doc of [openscad-generate](https://github.com/yannickbattail/openscad-generate)

## Other interesting designs

- [mugImage](https://github.com/yannickbattail/openscad-models/tree/main/mug/mugImage)

## License

[GPL](https://www.gnu.org/licenses/gpl-3.0.html)

[CC BY](https://creativecommons.org/licenses/by/4.0/)
