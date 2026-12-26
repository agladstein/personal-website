#!/bin/sh
set -eu

version=0.162.1
expected_sha256=ed246e094d3d5c54583ffcebd8c98529072f57901bd3b1bb2f1fdc968766f13d
asset_url="https://github.com/gohugoio/hugo/releases/download/v${version}/hugo_extended_${version}_darwin-universal.pkg"

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
project_root=$(CDPATH= cd -- "$script_dir/.." && pwd -P)
cd "$project_root"

if [ "$(uname -s)" != Darwin ]; then
  printf '%s\n' "This installer requires macOS." >&2
  exit 1
fi

for command_name in awk chmod cp curl find mkdir mktemp mv pkgutil sed shasum; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$command_name" >&2
    exit 1
  fi
done

if [ -L .tools ]; then
  printf '%s\n' "Refusing to install through a .tools symlink." >&2
  exit 1
fi
if [ -e .tools ] && [ ! -d .tools ]; then
  printf '%s\n' ".tools exists and is not a directory." >&2
  exit 1
fi
mkdir -p .tools

install_dir=".tools/hugo/$version"
destination="$install_dir/bin/hugo"
for directory in .tools/hugo "$install_dir" "$install_dir/bin"; do
  if [ -L "$directory" ]; then
    printf 'Refusing to install through a symlink: %s\n' "$directory" >&2
    exit 1
  fi
done
mkdir -p "$install_dir/bin"
if [ -L "$destination" ] || [ -d "$destination" ]; then
  printf 'Refusing to replace non-regular Hugo target: %s\n' "$destination" >&2
  exit 1
fi

if [ -x "$destination" ]; then
  existing_version=$("$destination" version 2>&1) || {
    printf 'Existing Hugo binary failed: %s\n' "$destination" >&2
    exit 1
  }
  case "$existing_version" in
    *"v$version"*extended*)
      printf '%s\n' "$existing_version"
      printf 'Hugo Extended %s is already installed at %s\n' "$version" "$destination"
      exit 0
      ;;
  esac
fi

temporary_dir=$(mktemp -d "$project_root/.tools/.hugo-install.XXXXXX")
case "$temporary_dir" in
  "$project_root"/.tools/.hugo-install.*) ;;
  *)
    printf 'Unexpected temporary directory: %s\n' "$temporary_dir" >&2
    exit 1
    ;;
esac
: > "$temporary_dir/.created-by-hugo-installer"
cleanup() {
  if [ -f "$temporary_dir/.created-by-hugo-installer" ]; then
    rm -rf "$temporary_dir"
  fi
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

package="$temporary_dir/hugo-extended.pkg"
curl --fail --location --silent --show-error --output "$package" "$asset_url"
actual_sha256=$(shasum -a 256 "$package" | awk '{print $1}')
if [ "$actual_sha256" != "$expected_sha256" ]; then
  printf 'Hugo package SHA-256 mismatch: expected %s, got %s\n' "$expected_sha256" "$actual_sha256" >&2
  exit 1
fi
printf 'Hugo package SHA-256 verified: %s\n' "$actual_sha256"

pkgutil --expand-full "$package" "$temporary_dir/expanded"
hugo_binary=$(find "$temporary_dir/expanded" -type f -name hugo -perm -111 -print | sed -n '1p')
if [ -z "$hugo_binary" ]; then
  printf '%s\n' "The verified Hugo package did not contain an executable named hugo." >&2
  exit 1
fi

new_binary="$temporary_dir/hugo"
cp "$hugo_binary" "$new_binary"
chmod 0755 "$new_binary"
installed_version=$("$new_binary" version 2>&1) || {
  printf '%s\n' "The extracted Hugo binary failed its version check." >&2
  exit 1
}
case "$installed_version" in
  *"v$version"*extended*) ;;
  *)
    printf 'Unexpected Hugo version or edition: %s\n' "$installed_version" >&2
    exit 1
    ;;
esac

mv -f "$new_binary" "$destination"
printf '%s\n' "$installed_version"
printf 'Installed Hugo Extended %s at %s\n' "$version" "$destination"
