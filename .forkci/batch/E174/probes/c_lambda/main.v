fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		println([1, 2].map(it + x))
	}
}

fn main() {
	run()
}
