fn get(n int) ?int {
	return n
}

fn run(maybe ?int) {
	x := maybe != none && maybe > 3
	println(x)
}

fn main() {
	run(get(5))
}
