struct Pos {
	x int
}

fn get(p Pos) int {
	return p.x
}

fn call(println fn (Pos) int) int {
	return println(Pos{7})
}

fn main() {
	x := call(get)
	assert x == 7
}
