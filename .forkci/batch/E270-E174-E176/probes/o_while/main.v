fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	for x != none {
		println(x + 1)
		break
	}
}

fn main() {
	run()
}
