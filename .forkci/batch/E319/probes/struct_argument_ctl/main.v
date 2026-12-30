struct Pos {
	x int
}

fn get(p Pos) int {
	return p.x
}

fn call(act fn (Pos) int) int {
	return act(Pos{7})
}

fn main() {
	x := call(get)
	assert x == 7
}
