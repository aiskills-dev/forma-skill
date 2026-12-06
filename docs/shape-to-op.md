# Shape to op map

| You want | Use | Example |
|---|---|---|
| Plate with holes | `box`, `cut(cyl, at=[...])` | [flange](../examples/flange.forma) |
| Round vessel | `revolve`, `shell` | [vase](../examples/vase.forma) |
| Rounded box with a cavity | `box`, `bevel(vertical)`, `shell` | [enclosure](../examples/enclosure.forma) |
| Gear | `gear` | [gear](../examples/gear.forma) |
| Hex part | `cyl(segs=6)` | [hex nut](../examples/hexnut.forma) |
| Screw thread | `thread`, `add` | [bolt](../examples/bolt.forma) |
| Tubes joined | `pipe`, `rot`, `add` | [pipe tee](../examples/pipe_tee.forma) |
| Tapered roof | `loft` | [house](../examples/house.forma) |
