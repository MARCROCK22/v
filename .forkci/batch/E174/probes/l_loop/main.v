fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

fn run(x ?int) {
	mut n := 0
	for i in 0 .. 3 {
		if x != none {
			n += x + i
		}
	}
	println(n)
}

fn main() {
	run(get(5))
}
