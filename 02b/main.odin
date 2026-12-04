package main

import "core:fmt"

WAYPOINTS := "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"
ROBO_PROG := #load("robo_prog.txt")
cur_pos := 0

Color :: enum {
	r,
	o,
	y,
	g,
	b,
	v,
}

DistMap :: [Color]int
instrumentedWaypoints: [48]DistMap = {}

color_from_char :: proc "contextless" (c: u8) -> (Color, bool) {
	switch c {
	case 'r':
		return .r, true
	case 'o':
		return .o, true
	case 'y':
		return .y, true
	case 'g':
		return .g, true
	case 'b':
		return .b, true
	case 'v':
		return .v, true
	}
	return nil, false
}

distmap_complete :: proc "contextless" (dm: DistMap) -> bool {
	for c in Color {
		if dm[c] == 0 do return false
	}
	return true
}

@(init)
init_directions :: proc "contextless" () {
	for _, i in WAYPOINTS {
		fi := i

		dm: DistMap = {}

		//look ahead
		j := 1
		dist := 1
		for distmap_complete(dm) == false {
			if j + fi >= len(WAYPOINTS) {
				fi = 0
				j = 0
			}

			c, ok := color_from_char(WAYPOINTS[j + fi])
			if !ok do continue

			if dm[c] == 0 {
				dm[c] = dist
			}

			dist += 1
			fi += 1
		}

		instrumentedWaypoints[i] = dm
	}

}

still_there :: proc(rem_robo_prog: [dynamic]u8, target_c: Color) -> (index: int) {
	for c, index in rem_robo_prog {
		color, ok := color_from_char(c)
		if !ok do continue

		if target_c == color do return
	}
	return -1
}

farthest_existing_dist :: proc(
	rem_robo_prog: [dynamic]u8,
	wp: DistMap,
) -> (
	color: Color,
	dist: int = 0,
	robo_index: int,
) {


	for d, c in wp {
		ri := still_there(rem_robo_prog, c)
		if d >= dist && ri > -1 {
			color = c
			dist = d
			robo_index = ri
		}
	}
	return
}

main :: proc() {
	fmt.printfln("instrumentedWaypoints: %v", instrumentedWaypoints)

	total_dist := 0
	pos := 0

	rem_robo_prog: [dynamic]u8
	append(&rem_robo_prog, ..ROBO_PROG)

	for len(rem_robo_prog) > 0 {
		wp := instrumentedWaypoints[pos]
		color, dist, robo_index := farthest_existing_dist(rem_robo_prog, wp)
		if robo_index == -1 do break

		ordered_remove(&rem_robo_prog, robo_index)

		fmt.printfln(
			"next dist: %i robo moves left: %i at pos %i and color: %i",
			dist,
			len(rem_robo_prog),
			pos,
			color,
		)

		total_dist += dist

		new_pos := pos + dist
		if new_pos >= len(WAYPOINTS) {
			pos = new_pos - len(WAYPOINTS)
		} else {
			pos = new_pos
		}
	}

	fmt.printfln("total_dist: %i", total_dist)
}
