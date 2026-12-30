fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

fn pick() ?int {
	if x != none {
		return x
	}
	return none
}

fn run() {
	println(pick() or { 0 })
}

fn main() {
	run()
}
