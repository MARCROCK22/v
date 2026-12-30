fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	if x != none {
		if true {
			x := 9
			println(x + 1)
		}
		println(x + 1)
	}
}

fn main() {
	run()
}
