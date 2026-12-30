fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		for x in [1, 2] {
			println(x + 1)
		}
		println(x + 1)
	}
}

fn main() {
	run()
}
