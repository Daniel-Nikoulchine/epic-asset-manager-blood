#!/bin/sh
set -eu
export HOME=$(mktemp -d)
trap 'rm -rf "$HOME"' EXIT
export PATH="$HOME:$PATH" XDG_CONFIG_HOME="$HOME/.config" XDG_CACHE_HOME="$HOME/.cache"
cache="$HOME/.cache/epic-asset-manager"
project="$HOME/Documents/Unreal Projects/Test"
mkdir -p "$cache" "$project"
echo '{}' > "$project/Test.uproject"
cat > "$HOME/secret-tool" <<'END'
#!/bin/sh
echo '{"account_id":"test","access_token":"fake","access_until":0}'
END
chmod +x "$HOME/secret-tool"
echo '{"items":[{"id":"a","catalog":"ue","kind":"Asset","title":"Castle","releases":[{"id":"r"}]}]}' > "$cache/library-$(printf test|sha1sum|cut -d' ' -f1).json"
eam() { build/epic-asset-manager --cli "$@"; }
data="$HOME/Documents/EpicVault/r/data/Content"
mkdir -p "$data"
echo original > "$data/Test.uasset"
eam projects list | grep -q 'Test.uproject'
eam assets search castle --json | grep -q '"id":"a"'
test "$(eam assets search missing)" = '[]'
eam assets info a | grep -q Castle
if eam assets info missing; then exit 1; fi
eam downloads status | grep -Fq '"complete":["r"]'
if eam assets install a r --project "$HOME"; then exit 1; fi
eam assets install a r --project "$project/Test.uproject"
cmp "$data/Test.uasset" "$project/Content/Test.uasset"
echo modified > "$project/Content/Test.uasset"
eam assets install a r --project "$project/Test.uproject"
grep -q modified "$project/Content/Test.uasset"
