fn list() ?[2]int {
	return [1, 2]!
}

const x = list()

fn run() {
	if x != none {
		println(x[1])
	}
}

fn main() {
	run()
}
