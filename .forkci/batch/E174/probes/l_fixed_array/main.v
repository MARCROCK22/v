fn list() ?[2]int {
	return [1, 2]!
}

fn run(x ?[2]int) {
	if x != none {
		println(x[1])
	}
}

fn main() {
	run(list())
}
