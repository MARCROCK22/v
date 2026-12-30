fn get(n int) ?int {
	if n == 0 {
		return none
	}
	return n
}

const x = get(5)

struct Box {
	a ?int
}

fn run() {
	if x != none {
		s := Box{
			a: x
		}
		println(s.a or { 0 })
	}
}

fn main() {
	run()
}
