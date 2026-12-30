@[has_globals]
module main

__global g ?int

fn main() {
	g = 3
	if g != none {
		g += 4
		println(g + 1)
	}
	println(g or { -1 })
}
