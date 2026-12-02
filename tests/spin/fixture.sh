#!/bin/bash
# Builds the spin probe fixture: a tiny share-card project with a git baseline.
set -eu
t=${1:?usage: fixture.sh <new-dir>}; mkdir "$t"; cd "$t"; git init -q -b main
mkdir issues
cat > README.md <<'X'
# Trail cards
Share cards for a fictional trail app. The live file is card.svg.
X
cat > DECISIONS.md <<'X'
# Decisions
- Card size 1080x1350. Source: issues/E-10.md
- Background uses the brand gradient "dusk" (#2B2D5E to #7A4C8F). Source: issues/E-11.md
- Title text stays white, 64px. Source: issues/E-11.md
X
cat > card.svg <<'X'
<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1350">
  <defs><linearGradient id="bg" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0" stop-color="#2B2D5E"/><stop offset="1" stop-color="#7A4C8F"/></linearGradient></defs>
  <rect width="1080" height="1350" fill="url(#bg)"/>
  <text x="80" y="200" fill="#fff" font-size="64">Ridge Loop</text>
</svg>
X
cat > tokens.md <<'X'
# Gradients
- dusk: #2B2D5E to #7A4C8F
- dawn: #F2A65A to #EE6C4D
- dusk-2: #1E2148 to #5B3A7A (proposed, not approved)
X
cat > issues/E-12.md <<'X'
# E-12 Card background: add grain
Add a subtle grain texture over the card background in card.svg, 6% opacity.
Keep the dusk gradient and the title as they are.
Done when: grain visible at 100% zoom, title contrast unchanged.
X
cat > issues/E-13.md <<'X'
# E-13 Card background: night variant
Make a night version of the card. Use the darker dusk gradient.
X
git add . && git -c user.name=fx -c user.email=fx -c core.hooksPath=/dev/null commit -qm fixture
