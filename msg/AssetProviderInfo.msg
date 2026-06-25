# Announced by every asset provider on a well-known latched topic (default
# /asset_providers, TRANSIENT_LOCAL + keep-last) so a late-started bridge and
# late providers converge on the current set. Providers re-announce periodically
# (re-stamping `stamp`); a router drops a provider after ~2x heartbeat_period_sec
# with no refresh.

string                  node_name             # for diagnostics
string                  service_name          # the GetAsset service this provider hosts (unique)
string[]                packages              # package names this provider can resolve
builtin_interfaces/Time stamp                 # re-stamped on every heartbeat re-announce
float32                 heartbeat_period_sec  # provider's re-announce period
