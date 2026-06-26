# husarion_asset_msgs — AI context

The **open ROS 2 interface for serving `package://` assets** (meshes, textures,
URDF resources) over the ROS graph — the contract shared by asset *providers*
and *clients*. A pure interface package (ament/colcon, no code):

- `srv/GetAsset` — request `{uri, offset, length}` → reply
  `{success, error, media_type, total_size, content_hash, data}`. **Ranged**
  (offset+length) so large meshes chunk; `total_size` lets the client drive
  chunking; `content_hash` (`sha256:…`) is over the FULL asset and **stable
  across chunks** (cache key + integrity check).
- `msg/AssetProviderInfo` — a provider announces which `package://` packages it
  owns (+ heartbeat), so a router can map a requested package → the owning
  provider.

## Load-bearing invariants

- **This is a PUBLIC STANDARD, not an app-internal type.** Others may implement
  providers/clients against it — it's split out from the reference implementation
  for exactly that reason. Treat the field layout as an ABI: version
  conservatively, prefer additive changes.
- **Keep the repo public.** Consumers (the reference provider, the rosbridge
  bridge that calls `get_asset`, any snap) pull it via a git-URL build context;
  CI buildkit git fetches are unauthenticated, so a private repo 401s the build.
- The contract is **rendering-agnostic** — bytes + a `media_type` string only, no
  geometry/scene semantics. Keep it that way.

## Reference implementation

`husarion_asset_server` (Rust/r2r) implements `GetAsset` + the announce; its
`asset_conformance` binary is the conformance suite for any provider.

## Conventions

Commit as the operator with **no `Co-Authored-By` Claude trailer**; never push.
Verify with `colcon build --packages-select husarion_asset_msgs` in a sourced
ROS 2 env.
