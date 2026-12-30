@[generated]
module main

const size = 2
const thing_count = 3

struct thing {
	n int
}

struct Thing {
	n int
}

struct Box[T] {
	v T
}

struct Row {
	cells  [size]Thing
	small  [thing_count]thing
	values [size]int
	boxes  [size]Box[int]
	grid   [size][thing_count]u8
}

fn sum(cells [size]Thing) int {
	mut n := 0
	for c in cells {
		n += c.n
	}
	return n
}

fn main() {
	r := Row{}
	println('${r.cells.len} ${r.small.len} ${r.values.len} ${r.boxes.len} ${r.grid[1].len}')
	println(sum([Thing{1}, Thing{2}]!))
	mut a := [size]thing{}
	a[1] = thing{4}
	println(a[1].n)
	b := Box[[size]int]{
		v: [1, 2]!
	}
	println(b.v[1])
}
