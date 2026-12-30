fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

const y = get(7)

fn run() {
	if x != none {
		if y != none {
			println(x + y)
		}
	}
}

fn main() {
	run()
}
