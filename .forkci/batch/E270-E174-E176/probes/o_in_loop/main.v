fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	for n in 0 .. 2 {
		if x != none {
			println(x + n)
			x := 9 + n
			println(x)
		}
	}
}

fn main() {
	run()
}
