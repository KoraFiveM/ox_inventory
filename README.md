# ox_inventory (Kora compatibility shim)

Kora compatibility shim for scripts that expect `ox_inventory` item images. It serves image paths for `kora_inventory` and is **not** ox_inventory or an inventory implementation.

It serves item artwork at:

```text
nui://ox_inventory/web/images/<image>
```

When started with Kora Inventory, its one-time sync copies artwork from `kora_inventory/images/` into this resource's `web/images/` folder. The generated images are ignored by Git and are not committed here.

The Kora qb-inventory image shim links `qb-inventory/html/images` to this resource's `web/images`, so both legacy URLs share this one compatibility copy.

## Requirements and installation

Requires `kora_inventory`. Only needed when legacy scripts reference `nui://ox_inventory/...` images; the Kora installer / txAdmin recipe handles it. Manually:

1. Place this repository in your resources directory as `ox_inventory` (for example, under `[compat]`). Do not run the real ox_inventory resource at the same time.
2. Ensure this resource and `kora_inventory` are started. The sync waits for Kora Inventory, copies the current images, refreshes the resource packfile, and restarts this resource once if files were copied.
3. Keep this resource running so clients can load the NUI image URL.
4. After the first sync finishes, refresh and restart `qb-inventory` (or restart the server) so its packfile picks up the linked files.

If the server restricts resource command execution, allow this resource to run `refresh` and `restart` in `server.cfg`:

```cfg
add_ace resource.ox_inventory command.refresh allow
add_ace resource.ox_inventory command.restart allow
```

The sync runs once per resource start. Restart `ox_inventory` after adding or changing files in `kora_inventory/images/`, then refresh and restart `qb-inventory`.

## Licence

See [LICENSE](LICENSE).
