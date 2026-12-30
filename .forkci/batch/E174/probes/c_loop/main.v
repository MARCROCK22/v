fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn run() {
	mut n := 0
	for i in 0 .. 3 {
		if x != none {
			n += x + i
		}
	}
	println(n)
}

fn main() {
	run()
}
