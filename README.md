# images

Fristad image assembly: builder/packages + base/workstation/gaming/nvidia
bootc images. Plan: HuntedRaven7/images#1, master HuntedRaven7/Fristad#91.

Bootc-only. Gems is Debian/APT only; Arch packages are built here into one
GHCR packages layer, consumed bind-mounted / as a local file repo in-job,
digest-pinned, never a floating channel tag (Utah-style).

```
builder -> packages -> base/base-gaming -> {fristad, fristad-nvidia,
                                            fristad-gaming, fristad-nvidia-gaming}
```
Channels `:stable`/`:testing`; CI builds testing only, stable is promotion.
Builds go red when they don't build — no continue-on-error masking.
Common configs live in the future `common` repo, consumed digest-pinned.
Later: everything moves to a Project Fristad GitHub org (rename, not re-arch).

Scaffold status: structure + contracts only. Recipes/package lists migrate
from Fristad PR #90 after parity is proven; nothing here claims a built image.
