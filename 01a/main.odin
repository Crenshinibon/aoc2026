package main

import "core:fmt"
import "core:strconv"
import "core:strings"

input := #load("input.txt", string)

Counter :: [999]int
Top :: struct {
	id:    int,
	count: int,
}

main :: proc() {

	lines := strings.split_lines(input)
	fmt.printfln("AOC 2026 - day 1 \n %i", len(lines))

	c := Counter{}
	for line in lines {
		id, ok := strconv.parse_int(line)
		if !ok {
			fmt.printfln("Not a number: %s", line)
		}
		c[id] += 1
	}


	top1 := Top{}
	top2 := Top{}
	top3 := Top{}

	for count, id in c {
		fmt.printfln("Found %i %i times", id, count)

		if count >= top1.count {
			top3 = top2
			top2 = top1
			top1 = Top{id, count}
		} else if count >= top2.count {
			top3 = top2
			top2 = Top{id, count}
		} else if count >= top3.count {
			top3 = Top{id, count}
		}
	}

	fmt.printfln("Top 1: %i with %i occurences", top1.id, top1.count)
	fmt.printfln("Top 2: %i with %i occurences", top2.id, top2.count)
	fmt.printfln("Top 3: %i with %i occurences", top3.id, top3.count)

	fmt.printfln("Result: %i", top3.id * top2.id * top1.id)
}
