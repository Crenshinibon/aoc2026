package main

import "core:fmt"
import "core:strconv"
import "core:strings"

input := #load("input.txt", string)

Counter :: [999]int
Bottom :: struct {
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
			continue
		}

		c[id] += 1
	}


	b1 := Bottom {
		count = 999,
	}
	b2 := Bottom {
		count = 999,
	}
	b3 := Bottom {
		count = 999,
	}

	for count, id in c {
		fmt.printfln("Found %i %i times", id, count)

		if count == 0 do continue

		if count <= b1.count {
			b3 = b2
			b2 = b1
			b1 = Bottom{id, count}
		} else if count <= b2.count {
			b3 = b2
			b2 = Bottom{id, count}
		} else if count <= b3.count {
			b3 = Bottom{id, count}
		}
	}

	fmt.printfln("Bottom 1: %i with %i occurences", b1.id, b1.count)
	fmt.printfln("Bottom 2: %i with %i occurences", b2.id, b2.count)
	fmt.printfln("Bottom 3: %i with %i occurences", b3.id, b3.count)

	fmt.printfln("Result: %i", b3.id * b2.id * b1.id)
}
