fn get(n int) ?int {
	return n
}

fn run(maybe ?int) bool {
	return maybe != none && maybe > 3
}

fn main() {
	println(run(get(5)))
}
