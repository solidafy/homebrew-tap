#!/usr/bin/env bash
# Checks Formula/solidafy.rb the way a customer's Homebrew reads it: style, a strict
# online audit, an install from the published release, the formula's own test, and
# the installed binary reporting the formula's version. Run by ci.yaml inside the
# pinned homebrew/brew image, with this repository mounted read-only at $1.
set -euo pipefail

repo="$1"
formula="$repo/Formula/solidafy.rb"
expected="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$formula")"
if [ -z "$expected" ]; then
  echo "::error file=Formula/solidafy.rb::no version \"X.Y.Z\" line"
  exit 1
fi

# The formula is checked under the name customers install it by.
brew tap-new --no-git solidafy/tap >/dev/null
cp "$formula" "$(brew --repository solidafy/tap)/Formula/solidafy.rb"

brew style solidafy/tap/solidafy
brew audit --strict --online --formula solidafy/tap/solidafy
brew install --formula solidafy/tap/solidafy
brew test solidafy/tap/solidafy

actual="$(solidafy --version)"
if [ "$actual" != "$expected" ]; then
  echo "::error file=Formula/solidafy.rb::the formula installs ${expected}, but solidafy --version prints ${actual}"
  exit 1
fi
echo "solidafy ${actual} installs and runs on $(uname -m)."
