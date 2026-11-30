#!/usr/bin/env bash
# Regenerate the pictures in renders/ from source/bed.scad and parts/*.scad.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p renders
export LIBGL_ALWAYS_SOFTWARE=${LIBGL_ALWAYS_SOFTWARE:-1}
size=1600,1000

shot() { # name file camera [extra openscad args...]
	local name=$1 file=$2 camera=$3; shift 3
	openscad -q -o "renders/$name.png" --imgsize=$size --camera="$camera" --colorscheme=Tomorrow "$@" "$file"
	echo "renders/$name.png"
}

bed=source/bed.scad
shot perspective    $bed 3300,4300,2000,0,800,400
shot front          $bed 0,3800,900,0,0,750 -D show_futon=false
shot low-side       $bed 3200,3300,400,0,900,200
shot foot           $bed 1300,4400,600,0,1300,200
shot storage-open   $bed -2600,3900,2300,-300,900,100 -D box_open=700 -D foot_open=700 -D show_futon=false
shot plan           $bed 0,990,5000,0,990,0 --projection=o --viewall --autocenter -D show_futon=false -D show_headboard=false -D show_tables=false
shot headboard-join $bed 900,1400,800,900,0,750 -D show_futon=false

shot headboard      parts/headboard.scad 1700,3400,1500,0,0,600
shot base           parts/base.scad 2600,3800,1800,0,900,200 --viewall --autocenter
shot base-under     parts/base.scad 2600,3600,-1200,0,900,300 --viewall --autocenter -D with_storage=false
shot table          parts/table.scad 2400,1600,1300,1130,170,400 --viewall --autocenter
