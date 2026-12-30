struct P {
	x int
}

fn (p P) of[U](value U) int {
	return p.x
}

fn main() {
	ps := [P{1}]
	println(ps.any(|p| p.nothing == 1))
}
