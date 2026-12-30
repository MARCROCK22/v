struct Pos {
	x int
}

fn get(p Pos) int {
	return p.x
}

fn call(panic fn (Pos) int) int {
	return panic(Pos{7})
}

fn main() {
	x := call(get)
	assert x == 7
}
