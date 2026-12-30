struct P {
	x int
}

fn (p P) of[U](value U) int {
	return p.x
}

fn main() {
	ps := [P{1}]
	println(ps.sorted(|p, q| p.nothing() < q.nothing()))
}
